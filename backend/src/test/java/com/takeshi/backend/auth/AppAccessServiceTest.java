package com.takeshi.backend.auth;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

import java.time.OffsetDateTime;
import java.util.Optional;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.NullSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.beans.BeanUtils;
import org.springframework.test.util.ReflectionTestUtils;

import com.google.firebase.auth.FirebaseToken;
import com.takeshi.backend.entity.AppAllowedUser;
import com.takeshi.backend.exception.AppAccessDeniedException;
import com.takeshi.backend.repository.AppAllowedUserRepository;

/**
 * Covers the access rules: who is let in, who is refused, and with which message.
 *
 * <p>Not covered: whether a newly linked Firebase UID is written to the database.
 * That depends on {@code @Transactional}, which needs a test with a real database.
 */
@ExtendWith(MockitoExtension.class)
class AppAccessServiceTest {

    private static final String EMAIL = "user@example.com";
    private static final String UID = "firebase-uid";

    @Mock
    private AppAllowedUserRepository repository;

    @Mock
    private FirebaseToken token;

    private AppAccessService service;

    @BeforeEach
    void setUp() {
        service = new AppAccessService(repository);
    }

    // ---- Refused ----

    @ParameterizedTest
    @NullSource
    @ValueSource(strings = { "", " " })
    void deniesMissingEmail(String email) {
        when(token.getEmail()).thenReturn(email);

        assertDenied("Google email is required.");
        verifyNoInteractions(repository);
    }

    @Test
    void deniesUnverifiedEmail() {
        when(token.getEmail()).thenReturn(EMAIL);
        when(token.isEmailVerified()).thenReturn(false);

        assertDenied("Verified Google email is required.");
        verifyNoInteractions(repository);
    }

    @Test
    void deniesEmailNotOnAllowlist() {
        givenVerifiedEmail();
        when(repository.findByEmailIgnoreCase(EMAIL)).thenReturn(Optional.empty());

        assertDenied("This demo is available upon request.");
    }

    @Test
    void deniesInactiveUserWithoutLinkingUid() {
        AppAllowedUser user = allowedUser(false, null, null);
        givenVerifiedEmail();
        givenUserOnAllowlist(user);

        assertDenied("Demo access is inactive or expired.");
        assertNull(user.getFirebaseUid());
    }

    @Test
    void deniesExpiredUserWithoutLinkingUid() {
        AppAllowedUser user = allowedUser(true, OffsetDateTime.now().minusDays(1), null);
        givenVerifiedEmail();
        givenUserOnAllowlist(user);

        assertDenied("Demo access is inactive or expired.");
        assertNull(user.getFirebaseUid());
    }

    @Test
    void deniesDifferentUidAndKeepsSavedUid() {
        AppAllowedUser user = allowedUser(true, null, "another-uid");
        givenVerifiedEmail();
        givenUserOnAllowlist(user);
        when(token.getUid()).thenReturn(UID);

        assertDenied("This Google account does not match the registered Firebase user.");
        assertEquals("another-uid", user.getFirebaseUid());
    }

    // ---- Allowed ----

    @ParameterizedTest
    @NullSource
    @ValueSource(strings = { " " })
    void allowsFirstLoginAndLinksUid(String savedUid) {
        AppAllowedUser user = allowedUser(true, OffsetDateTime.now().plusDays(1), savedUid);
        givenVerifiedEmail();
        givenUserOnAllowlist(user);
        when(token.getUid()).thenReturn(UID);

        AppAllowedUser result = service.requireAllowedUser(token);

        assertSame(user, result);
        assertEquals(UID, user.getFirebaseUid());
    }

    @Test
    void allowsLaterLoginWithSameUid() {
        AppAllowedUser user = allowedUser(true, null, UID);
        givenVerifiedEmail();
        givenUserOnAllowlist(user);
        when(token.getUid()).thenReturn(UID);

        AppAllowedUser result = service.requireAllowedUser(token);

        assertSame(user, result);
        assertEquals(UID, user.getFirebaseUid());
    }

    // ---- Helpers ----

    private void givenVerifiedEmail() {
        when(token.getEmail()).thenReturn(EMAIL);
        when(token.isEmailVerified()).thenReturn(true);
    }

    private void givenUserOnAllowlist(AppAllowedUser user) {
        when(repository.findByEmailIgnoreCase(EMAIL)).thenReturn(Optional.of(user));
    }

    /** Every refusal throws the same exception class, so the message shows which rule refused. */
    private void assertDenied(String expectedMessage) {
        AppAccessDeniedException exception = assertThrows(
                AppAccessDeniedException.class,
                () -> service.requireAllowedUser(token));

        assertEquals(expectedMessage, exception.getMessage());
    }

    /**
     * A real entity rather than a mock, so the active and expiry rules really run. The entity has
     * no public constructor or setters, so its fields are set by reflection.
     */
    private static AppAllowedUser allowedUser(
            boolean active,
            OffsetDateTime expiresAt,
            String firebaseUid) {
        AppAllowedUser user = BeanUtils.instantiateClass(AppAllowedUser.class);
        ReflectionTestUtils.setField(user, "active", active);
        ReflectionTestUtils.setField(user, "expiresAt", expiresAt);
        ReflectionTestUtils.setField(user, "firebaseUid", firebaseUid);
        return user;
    }
}
