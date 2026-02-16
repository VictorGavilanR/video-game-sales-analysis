-- View: public.v_analisis_geografico

-- DROP VIEW public.v_analisis_geografico;

CREATE OR REPLACE VIEW public.v_analisis_geografico
 AS
 SELECT platform AS consola,
    genre AS genero,
    round(sum(na_sales), 2) AS ventas_na,
    round(sum(eu_sales), 2) AS ventas_eu,
    round(sum(jp_sales), 2) AS ventas_jp,
    round(sum(other_sales), 2) AS ventas_otros
   FROM vgsales
  GROUP BY platform, genre;

ALTER TABLE public.v_analisis_geografico
    OWNER TO postgres;

