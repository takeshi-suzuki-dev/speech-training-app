-- Seed categories: the seven system categories every user sees.
-- Ownerless (owner_firebase_uid stays null), which is what makes them read-only in the app.
insert into public.sentence_categories (category_key, display_name, description, sort_order, is_active)
values
  ('req_design',       'Requirements & Design',    'Clarifying what to build and explaining how you plan to build it', 1, true),
  ('implementation',   'Implementation',           'Describing the code you write and the changes you make', 2, true),
  ('troubleshooting',  'Troubleshooting',          'Reporting a problem, tracing its cause, confirming the fix', 3, true),
  ('testing_review',   'Testing & Review',         'Tests, pull requests, and the conversation around a review', 4, true),
  ('git_release',      'Git & Release',            'Branching, merging, deploying, and rolling back', 5, true),
  ('progress_collab',  'Progress & Collaboration', 'Stand-ups, delays, blockers, and estimates', 6, true),
  ('coding_interview', 'Coding Interview',         'Thinking out loud while solving a problem', 7, true)
on conflict (category_key) do nothing;
