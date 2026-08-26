-- Retires the four Phase 1 seed categories and their 25 sentences.
--
-- The practice content is replaced by the Software Engineer Active Core: 53 sentences across seven
-- categories, built around the vocabulary an engineer actually says in an international team. The
-- Phase 1 set was general conversation practice and no longer matches what the app is for.
--
-- The rows are deactivated rather than deleted, which is also what deleteUserTemplate does:
-- training_attempts.sentence_id is on delete set null, so deleting a sentence would leave past
-- scores with no sentence attached. Each attempt keeps its own copy of the text in reference_text,
-- but the link back to the sentence is worth keeping while the history is still short.
--
-- Their audio rows and mp3 files are left in place. Reactivating a sentence then costs nothing,
-- where regenerating the audio would spend TTS credits.
--
-- Nothing here touches user-created categories or sentences: the filter requires
-- owner_firebase_uid to be null, which only seed content is.

update public.sentence_templates
set is_active = false
where owner_firebase_uid is null
  and category_id in (
    select id
    from public.sentence_categories
    where category_key in ('daily', 'interview', 'tech', 'portfolio')
  );

update public.sentence_categories
set is_active = false
where category_key in ('daily', 'interview', 'tech', 'portfolio');
