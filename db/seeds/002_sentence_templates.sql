-- Seed 53 sentence templates using dynamic EXECUTE.
-- This uses the same path that succeeded for all 53 rows in the diagnostic run.
-- Original template_key values and sentence contents are preserved.
-- If any row fails, the exception reports its template_key and aborts the statement.

do $seed$
declare
  v_state text;
  v_msg text;
begin
  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'req_design'),
      'core_req_design_01',
      'Clarify requirements',
      'The requirements aren''t completely clear yet. Before I start the design, I''d like to clarify how this should behave when the input is empty.',
      'The requirements aren''t completely clear yet. Before I start the design, I''d like to clarify how this should behave when the input is empty.',
      'The requirements aren''t completely clear yet. Before I start the design, I''d like to clarify how this should behave when the input is empty.',
      'medium',
      1,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_req_design_01', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'req_design'),
      'core_req_design_02',
      'Confirm your understanding',
      'So, if I understand correctly, we only need to update the frontend for now. Let me know if I''ve missed anything.',
      'So, if I understand correctly, we only need to update the frontend for now. Let me know if I''ve missed anything.',
      'So, if I understand correctly, we only need to update the frontend for now. Let me know if I''ve missed anything.',
      'medium',
      2,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_req_design_02', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'req_design'),
      'core_req_design_03',
      'Explain the design',
      'I designed the API layer to stay thin and moved the business logic into the service layer. That should make it easier to test and maintain.',
      'I designed the API layer to stay thin and moved the business logic into the service layer. That should make it easier to test and maintain.',
      'I designed the API layer to stay thin and moved the business logic into the service layer. That should make it easier to test and maintain.',
      'hard',
      3,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_req_design_03', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'req_design'),
      'core_req_design_04',
      'Compare approaches',
      'There are two approaches we can take. The first is simpler, while the second is more flexible.',
      'There are two approaches we can take. The first is simpler, while the second is more flexible.',
      'There are two approaches we can take. The first is simpler, while the second is more flexible.',
      'easy',
      4,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_req_design_04', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'req_design'),
      'core_req_design_05',
      'Discuss trade-offs',
      'The second approach is easier to maintain, but it will take longer to implement. That''s the main trade-off.',
      'The second approach is easier to maintain, but it will take longer to implement. That''s the main trade-off.',
      'The second approach is easier to maintain, but it will take longer to implement. That''s the main trade-off.',
      'medium',
      5,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_req_design_05', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'req_design'),
      'core_req_design_06',
      'Check the impact',
      'Before we make this change, I''d like to check the impact on the existing functionality and data.',
      'Before we make this change, I''d like to check the impact on the existing functionality and data.',
      'Before we make this change, I''d like to check the impact on the existing functionality and data.',
      'easy',
      6,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_req_design_06', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'req_design'),
      'core_req_design_07',
      'Update the design',
      'The requirements have changed, so I''ll update the design first and then modify the implementation to match it.',
      'The requirements have changed, so I''ll update the design first and then modify the implementation to match it.',
      'The requirements have changed, so I''ll update the design first and then modify the implementation to match it.',
      'medium',
      7,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_req_design_07', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'implementation'),
      'core_implementation_01',
      'Implement a feature',
      'I''ve finished the design and started implementing the feature. The main change is in the API layer.',
      'I''ve finished the design and started implementing the feature. The main change is in the API layer.',
      'I''ve finished the design and started implementing the feature. The main change is in the API layer.',
      'easy',
      1,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_implementation_01', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'implementation'),
      'core_implementation_02',
      'Modify existing code',
      'I need to modify this method to handle the new requirement without changing the existing behavior.',
      'I need to modify this method to handle the new requirement without changing the existing behavior.',
      'I need to modify this method to handle the new requirement without changing the existing behavior.',
      'easy',
      2,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_implementation_02', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'implementation'),
      'core_implementation_03',
      'Refactor the code',
      'I''ll extract this logic into a separate function so the code is easier to read, test, and maintain.',
      'I''ll extract this logic into a separate function so the code is easier to read, test, and maintain.',
      'I''ll extract this logic into a separate function so the code is easier to read, test, and maintain.',
      'medium',
      3,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_implementation_03', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'implementation'),
      'core_implementation_04',
      'Handle an edge case',
      'We need to handle this edge case separately. If the value is null, we should return an error instead of continuing.',
      'We need to handle this edge case separately. If the value is null, we should return an error instead of continuing.',
      'We need to handle this edge case separately. If the value is null, we should return an error instead of continuing.',
      'medium',
      4,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_implementation_04', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'implementation'),
      'core_implementation_05',
      'Validate input',
      'I''m validating the input before we process it. If the request is invalid, we return a clear error message.',
      'I''m validating the input before we process it. If the request is invalid, we return a clear error message.',
      'I''m validating the input before we process it. If the request is invalid, we return a clear error message.',
      'medium',
      5,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_implementation_05', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'implementation'),
      'core_implementation_06',
      'Call an API',
      'This method calls the endpoint, maps the response to our model, and returns the result.',
      'This method calls the endpoint, maps the response to our model, and returns the result.',
      'This method calls the endpoint, maps the response to our model, and returns the result.',
      'easy',
      6,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_implementation_06', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'implementation'),
      'core_implementation_07',
      'Update the database',
      'First, we fetch the record from the database. Then we update the status and save the changes.',
      'First, we fetch the record from the database. Then we update the status and save the changes.',
      'First, we fetch the record from the database. Then we update the status and save the changes.',
      'medium',
      7,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_implementation_07', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_01',
      'Report an issue',
      'There''s an issue with the login flow on staging. Users sometimes get an error after they submit the form.',
      'There''s an issue with the login flow on staging. Users sometimes get an error after they submit the form.',
      'There''s an issue with the login flow on staging. Users sometimes get an error after they submit the form.',
      'medium',
      1,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_01', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_02',
      'Reproduce the issue',
      'I can reproduce it consistently with the same input. It doesn''t happen locally, only on staging.',
      'I can reproduce it consistently with the same input. It doesn''t happen locally, only on staging.',
      'I can reproduce it consistently with the same input. It doesn''t happen locally, only on staging.',
      'easy',
      2,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_02', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_03',
      'Report intermittent failure',
      'It''s failing intermittently, maybe one in ten times. I''m checking the logs to see if there''s a pattern.',
      'It''s failing intermittently, maybe one in ten times. I''m checking the logs to see if there''s a pattern.',
      'It''s failing intermittently, maybe one in ten times. I''m checking the logs to see if there''s a pattern.',
      'hard',
      3,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_03', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_04',
      'Investigate the root cause',
      'I''m looking into the root cause now. I''m checking the logs and the recent changes first.',
      'I''m looking into the root cause now. I''m checking the logs and the recent changes first.',
      'I''m looking into the root cause now. I''m checking the logs and the recent changes first.',
      'easy',
      4,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_04', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_05',
      'Narrow down the cause',
      'I''ve narrowed it down to the authentication logic. I need a little more time to confirm exactly where it fails.',
      'I''ve narrowed it down to the authentication logic. I need a little more time to confirm exactly where it fails.',
      'I''ve narrowed it down to the authentication logic. I need a little more time to confirm exactly where it fails.',
      'hard',
      5,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_05', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_06',
      'Check the configuration',
      'The code is the same in both environments, so I suspect it''s a configuration issue. I''ll compare the settings on staging and production.',
      'The code is the same in both environments, so I suspect it''s a configuration issue. I''ll compare the settings on staging and production.',
      'The code is the same in both environments, so I suspect it''s a configuration issue. I''ll compare the settings on staging and production.',
      'hard',
      6,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_06', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_07',
      'Explain a performance problem',
      'This endpoint is slow because we query the database inside the loop. That''s the main bottleneck.',
      'This endpoint is slow because we query the database inside the loop. That''s the main bottleneck.',
      'This endpoint is slow because we query the database inside the loop. That''s the main bottleneck.',
      'easy',
      7,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_07', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_08',
      'Explain the root cause',
      'It turned out to be a race condition. Two requests were updating the same data at the same time.',
      'It turned out to be a race condition. Two requests were updating the same data at the same time.',
      'It turned out to be a race condition. Two requests were updating the same data at the same time.',
      'hard',
      8,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_08', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'troubleshooting'),
      'core_troubleshooting_09',
      'Implement a fix',
      'I''ve implemented a fix and I''m testing it now. If the tests pass, I''ll create a pull request.',
      'I''ve implemented a fix and I''m testing it now. If the tests pass, I''ll create a pull request.',
      'I''ve implemented a fix and I''m testing it now. If the tests pass, I''ll create a pull request.',
      'medium',
      9,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_troubleshooting_09', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'testing_review'),
      'core_testing_review_01',
      'Write unit tests',
      'I''m adding unit tests for the new logic, including the main cases and a few edge cases.',
      'I''m adding unit tests for the new logic, including the main cases and a few edge cases.',
      'I''m adding unit tests for the new logic, including the main cases and a few edge cases.',
      'easy',
      1,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_testing_review_01', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'testing_review'),
      'core_testing_review_02',
      'Run integration tests',
      'The unit tests are passing, so I''m running the integration tests now to make sure the components work together.',
      'The unit tests are passing, so I''m running the integration tests now to make sure the components work together.',
      'The unit tests are passing, so I''m running the integration tests now to make sure the components work together.',
      'medium',
      2,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_testing_review_02', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'testing_review'),
      'core_testing_review_03',
      'Investigate a failing test',
      'One of the integration tests is failing. I''m checking whether the problem is in the implementation or the test data.',
      'One of the integration tests is failing. I''m checking whether the problem is in the implementation or the test data.',
      'One of the integration tests is failing. I''m checking whether the problem is in the implementation or the test data.',
      'medium',
      3,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_testing_review_03', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'testing_review'),
      'core_testing_review_04',
      'Create a pull request',
      'I''ve created a pull request for the change. I''ve included a short summary of what changed and why.',
      'I''ve created a pull request for the change. I''ve included a short summary of what changed and why.',
      'I''ve created a pull request for the change. I''ve included a short summary of what changed and why.',
      'medium',
      4,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_testing_review_04', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'testing_review'),
      'core_testing_review_05',
      'Ask for a review',
      'Could you review the pull request when you have time? I''d especially like your feedback on the error handling.',
      'Could you review the pull request when you have time? I''d especially like your feedback on the error handling.',
      'Could you review the pull request when you have time? I''d especially like your feedback on the error handling.',
      'medium',
      5,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_testing_review_05', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'testing_review'),
      'core_testing_review_06',
      'Agree with a suggestion',
      'That makes sense. I''ll update the implementation and push the change today.',
      'That makes sense. I''ll update the implementation and push the change today.',
      'That makes sense. I''ll update the implementation and push the change today.',
      'easy',
      6,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_testing_review_06', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'testing_review'),
      'core_testing_review_07',
      'Suggest an alternative',
      'I see your point, but I''d rather keep the validation in the service layer. That way we only have to maintain it in one place.',
      'I see your point, but I''d rather keep the validation in the service layer. That way we only have to maintain it in one place.',
      'I see your point, but I''d rather keep the validation in the service layer. That way we only have to maintain it in one place.',
      'hard',
      7,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_testing_review_07', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'testing_review'),
      'core_testing_review_08',
      'Address review comments',
      'I''ve addressed the review comments and updated the pull request. I also refactored part of the code to make it easier to understand.',
      'I''ve addressed the review comments and updated the pull request. I also refactored part of the code to make it easier to understand.',
      'I''ve addressed the review comments and updated the pull request. I also refactored part of the code to make it easier to understand.',
      'hard',
      8,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_testing_review_08', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'git_release'),
      'core_git_release_01',
      'Pull the latest changes',
      'I''ve pulled the latest changes from the main branch and updated my branch. There are no conflicts.',
      'I''ve pulled the latest changes from the main branch and updated my branch. There are no conflicts.',
      'I''ve pulled the latest changes from the main branch and updated my branch. There are no conflicts.',
      'easy',
      1,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_git_release_01', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'git_release'),
      'core_git_release_02',
      'Commit and push',
      'I''ve committed the change with a short message explaining why. Then I pushed it to my branch.',
      'I''ve committed the change with a short message explaining why. Then I pushed it to my branch.',
      'I''ve committed the change with a short message explaining why. Then I pushed it to my branch.',
      'easy',
      2,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_git_release_02', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'git_release'),
      'core_git_release_03',
      'Resolve a merge conflict',
      'There''s a merge conflict in this file. I''ll resolve it and run the tests again before I push the change.',
      'There''s a merge conflict in this file. I''ll resolve it and run the tests again before I push the change.',
      'There''s a merge conflict in this file. I''ll resolve it and run the tests again before I push the change.',
      'hard',
      3,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_git_release_03', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'git_release'),
      'core_git_release_04',
      'Merge the change',
      'The pull request has been approved, so I''m going to merge it into the main branch.',
      'The pull request has been approved, so I''m gonna merge it into the main branch.',
      'The pull request has been approved, so I''m gonna merge it into the main branch.',
      'easy',
      4,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_git_release_04', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'git_release'),
      'core_git_release_05',
      'Deploy to staging',
      'I''ve deployed the latest version to the staging environment. Could you verify the behavior before we release it?',
      'I''ve deployed the latest version to the staging environment. Could you verify the behavior before we release it?',
      'I''ve deployed the latest version to the staging environment. Could you verify the behavior before we release it?',
      'medium',
      5,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_git_release_05', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'git_release'),
      'core_git_release_06',
      'Release to production',
      'The change has been deployed to production. Everything looks fine so far, but I''ll keep monitoring the logs for a while.',
      'The change has been deployed to production. Everything looks fine so far, but I''ll keep monitoring the logs for a while.',
      'The change has been deployed to production. Everything looks fine so far, but I''ll keep monitoring the logs for a while.',
      'medium',
      6,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_git_release_06', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'git_release'),
      'core_git_release_07',
      'Roll back a change',
      'The deployment caused an unexpected issue, so we rolled back the change. I''m investigating what went wrong.',
      'The deployment caused an unexpected issue, so we rolled back the change. I''m investigating what went wrong.',
      'The deployment caused an unexpected issue, so we rolled back the change. I''m investigating what went wrong.',
      'easy',
      7,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_git_release_07', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'progress_collab'),
      'core_progress_collab_01',
      'Give a stand-up update',
      'Yesterday I finished the API changes, and today I''m writing the tests. I don''t have any blockers right now.',
      'Yesterday I finished the API changes, and today I''m writing the tests. I don''t have any blockers right now.',
      'Yesterday I finished the API changes, and today I''m writing the tests. I don''t have any blockers right now.',
      'medium',
      1,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_progress_collab_01', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'progress_collab'),
      'core_progress_collab_02',
      'Report progress',
      'The implementation is on track, and I should have it ready by tomorrow afternoon. After that, I''ll start testing it.',
      'The implementation is on track, and I should have it ready by tomorrow afternoon. After that, I''ll start testing it.',
      'The implementation is on track, and I should have it ready by tomorrow afternoon. After that, I''ll start testing it.',
      'medium',
      2,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_progress_collab_02', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'progress_collab'),
      'core_progress_collab_03',
      'Report a delay',
      'It''s taking longer than expected because I found another dependency that needs to be updated. We''re about a day behind schedule.',
      'It''s taking longer than expected because I found another dependency that needs to be updated. We''re about a day behind schedule.',
      'It''s taking longer than expected because I found another dependency that needs to be updated. We''re about a day behind schedule.',
      'medium',
      3,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_progress_collab_03', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'progress_collab'),
      'core_progress_collab_04',
      'Explain a blocker',
      'I''m blocked because the API specification hasn''t been finalized yet. I can continue with the other parts, but I can''t finish the implementation until it''s ready.',
      'I''m blocked because the API specification hasn''t been finalized yet. I can continue with the other parts, but I can''t finish the implementation until it''s ready.',
      'I''m blocked because the API specification hasn''t been finalized yet. I can continue with the other parts, but I can''t finish the implementation until it''s ready.',
      'hard',
      4,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_progress_collab_04', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'progress_collab'),
      'core_progress_collab_05',
      'Ask for help',
      'I''m not sure about this part of the requirement. Could you take a look at it with me before I continue?',
      'I''m not sure about this part of the requirement. Could you take a look at it with me before I continue?',
      'I''m not sure about this part of the requirement. Could you take a look at it with me before I continue?',
      'medium',
      5,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_progress_collab_05', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'progress_collab'),
      'core_progress_collab_06',
      'Give an estimate',
      'Based on the current requirements, my estimate is about three days. That''s still a rough estimate, and I''d like a little more time to look into the details.',
      'Based on the current requirements, my estimate is about three days. That''s still a rough estimate, and I''d like a little more time to look into the details.',
      'Based on the current requirements, my estimate is about three days. That''s still a rough estimate, and I''d like a little more time to look into the details.',
      'hard',
      6,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_progress_collab_06', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_01',
      'Clarify the problem',
      'Before I start coding, let me make sure I understand the problem. We need to return the first matching value, correct?',
      'Before I start coding, let me make sure I understand the problem. We need to return the first matching value, correct?',
      'Before I start coding, let me make sure I understand the problem. We need to return the first matching value, correct?',
      'medium',
      1,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_01', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_02',
      'State an assumption',
      'I''m assuming the input can contain duplicates and that the array may be empty. Please let me know if that''s not correct.',
      'I''m assuming the input can contain duplicates and that the array may be empty. Please let me know if that''s not correct.',
      'I''m assuming the input can contain duplicates and that the array may be empty. Please let me know if that''s not correct.',
      'medium',
      2,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_02', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_03',
      'Start with a simple approach',
      'I''ll start with a simple solution first, and then see if we can optimize it. That will make the logic easier to explain.',
      'I''ll start with a simple solution first, and then see if we can optimize it. That will make the logic easier to explain.',
      'I''ll start with a simple solution first, and then see if we can optimize it. That will make the logic easier to explain.',
      'medium',
      3,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_03', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_04',
      'Iterate through an array',
      'First, I''ll iterate through the array. For each element, I''ll compare it with the target and update the result if it matches.',
      'First, I''ll iterate through the array. For each element, I''ll compare it with the target and update the result if it matches.',
      'First, I''ll iterate through the array. For each element, I''ll compare it with the target and update the result if it matches.',
      'medium',
      4,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_04', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_05',
      'Use a hash map',
      'I''ll use a hash map to keep track of the values we''ve already seen. That lets us look up each value quickly.',
      'I''ll use a hash map to keep track of the values we''ve already seen. That lets us look up each value quickly.',
      'I''ll use a hash map to keep track of the values we''ve already seen. That lets us look up each value quickly.',
      'medium',
      5,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_05', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_06',
      'Optimize the solution',
      'The first solution works, but it''s big O of n squared. We can improve it to big O of n by storing the values in a hash map.',
      'The first solution works, but it''s big O of n squared. We can improve it to big O of n by storing the values in a hash map.',
      'The first solution works, but it''s big O of n squared. We can improve it to big O of n by storing the values in a hash map.',
      'hard',
      6,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_06', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_07',
      'Walk through an example',
      'Let me walk through the code with a simple example. Suppose the input is an array containing two, seven, eleven, and fifteen.',
      'Let me walk through the code with a simple example. Suppose the input is an array containing two, seven, eleven, and fifteen.',
      'Let me walk through the code with a simple example. Suppose the input is an array containing two, seven, eleven, and fifteen.',
      'hard',
      7,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_07', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_08',
      'Check edge cases',
      'We should also consider edge cases, such as an empty array, duplicate values, or a missing result.',
      'We should also consider edge cases, such as an empty array, duplicate values, or a missing result.',
      'We should also consider edge cases, such as an empty array, duplicate values, or a missing result.',
      'easy',
      8,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_08', v_state, v_msg);
  end;

  begin
    execute $stmt$insert into public.sentence_templates
  (category_id, template_key, title, display_text, scoring_text, sample_audio_text, difficulty, sort_order, is_active)
values
  (
      (select id from public.sentence_categories where category_key = 'coding_interview'),
      'core_coding_interview_09',
      'Correct a mistake',
      'I found a bug in my logic. I was updating this value too late, so I''ll move this line before the next iteration.',
      'I found a bug in my logic. I was updating this value too late, so I''ll move this line before the next iteration.',
      'I found a bug in my logic. I was updating this value too late, so I''ll move this line before the next iteration.',
      'hard',
      9,
      true
    )
on conflict (template_key) do nothing;$stmt$;
  exception when others then
    get stacked diagnostics v_state = returned_sqlstate, v_msg = message_text;
    raise exception using message = format('FAILED template_key=%s | original_sqlstate=%s | message=%s', 'core_coding_interview_09', v_state, v_msg);
  end;

end
$seed$;