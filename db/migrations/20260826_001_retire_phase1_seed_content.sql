-- Retires the four Phase 1 seed categories and their 25 sentences.
--
-- The practice content is replaced by the Software Engineer Active Core: 53 sentences across seven
-- categories, built around the vocabulary an engineer actually says in an international team. The
-- Phase 1 set was general conversation practice and no longer matches what the app is for.
--
-- This follows what deleteUserTemplate does: the sentence itself is deactivated, while its audio
-- rows and favorites are deleted outright. The sentence stays because
-- training_attempts.sentence_id is on delete set null, so removing it would leave past scores with
-- no sentence attached. The audio rows go because nothing will read them again -- a deactivated
-- sentence is never listed, never played, and never scored -- and rows that no code maintains do
-- not stay true.
--
-- Nothing here touches user-created content: every statement is scoped to the four seed categories,
-- and the sentence filter additionally requires owner_firebase_uid to be null.

-- -----------------------------------------------------------------------------------------------
-- Before running: save the audio paths.
--
-- Deleting the rows below removes the only record of where these mp3 files live, and SQL cannot
-- reach Supabase Storage. Run this first and keep the output; the files can then be deleted from
-- the Storage console. Skipping this step leaves them orphaned with no way to find them again.
--
--   select sta.audio_path
--   from public.sentence_template_audios sta
--   join public.sentence_templates st on st.id = sta.sentence_template_id
--   join public.sentence_categories sc on sc.id = st.category_id
--   where sc.category_key in ('daily', 'interview', 'tech', 'portfolio')
--     and sta.audio_path is not null
--   order by sta.audio_path;
-- -----------------------------------------------------------------------------------------------

begin;

-- Favorites first: they point at sentences that are about to disappear from every listing.
delete from public.template_favorites tf
using public.sentence_templates st, public.sentence_categories sc
where tf.sentence_template_id = st.id
  and st.category_id = sc.id
  and sc.category_key in ('daily', 'interview', 'tech', 'portfolio');

delete from public.sentence_template_audios sta
using public.sentence_templates st, public.sentence_categories sc
where sta.sentence_template_id = st.id
  and st.category_id = sc.id
  and sc.category_key in ('daily', 'interview', 'tech', 'portfolio');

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

commit;
