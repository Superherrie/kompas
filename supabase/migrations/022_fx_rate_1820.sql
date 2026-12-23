-- 23 Dec 2026: the December USD card payment cleared at about R18.22 to the dollar, while the estimate rate was still
-- R16.70 (set in 017). An estimate more than 5% out is not recognised as the same payment when the statement arrives,
-- and would then show twice. The rate for estimates is now R18.20.
-- APPLY ORDER: after 017 (which sets 16.70).

insert into pf_settings (key, value) values ('fx_usd_zar', '18.20')
on conflict (key) do update set value = excluded.value;
