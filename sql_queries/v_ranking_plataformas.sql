-- View: public.v_ranking_plataformas

-- DROP VIEW public.v_ranking_plataformas;

CREATE OR REPLACE VIEW public.v_ranking_plataformas
 AS
 SELECT platform AS consola,
    genre AS genero,
    count(name) AS cantidad_titulos,
    round(sum(global_sales), 2) AS ventas_globales,
    round(avg(critic_score), 2) AS score_promedio,
    round(sum(global_sales) / count(name)::numeric, 2) AS ventas_por_juego
   FROM vgsales
  WHERE platform IS NOT NULL AND critic_score IS NOT NULL AND global_sales IS NOT NULL AND genre IS NOT NULL
  GROUP BY platform, genre;

ALTER TABLE public.v_ranking_plataformas
    OWNER TO postgres;

