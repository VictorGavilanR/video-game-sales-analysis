![Dashboard Preview](screenshots/portada.png)

# 🎮 Análisis Histórico de Ventas de Videojuegos (1980–2020)

## 📌 Descripción del Proyecto
Este proyecto presenta un análisis integral de la industria global de los videojuegos a partir de más de 16.000 registros históricos. El objetivo fue transformar datos crudos en información accionable, explorando patrones de consumo, evolución de plataformas y diferencias culturales entre mercados.

A través de un enfoque orientado a inteligencia de negocios, se identifican tendencias clave en la historia del sector, desde la era física hasta la transición digital.

---

## 🛠️ Stack Tecnológico
- **Base de Datos:** PostgreSQL (modelado mediante vistas SQL optimizadas)  
- **Visualización:** Power BI (dashboard interactivo con análisis temporal y geográfico)  
- **Control de Versiones:** GitHub + Git (estructura transparente usando formato `.pbip`)  
- **Portafolio Web:** Integrado en sitio personal desarrollado con Astro  

---

## 🏗️ Ingeniería de Datos (SQL)
La lógica de agregación y transformación se implementó directamente en la base de datos para mejorar rendimiento y escalabilidad del dashboard.

### Vistas principales:
- **v_analisis_geografico:** Consolida ventas por región (NA, EU, JP, Otros) y género.  
- **v_evolucion_regional:** Modela series temporales para detectar hitos históricos.  
- **v_dominancia_decadas:** Identifica plataformas dominantes por década.  

Este enfoque permite desacoplar la capa de visualización de la lógica analítica.

---

## 📊 Insights Clave
- **Market Share Global:** Europa lidera la participación con un 54,06%, seguida por Norteamérica (29,87%).  
- **Diferencias culturales:** Japón muestra una fuerte preferencia por RPG, mientras que los shooters dominan el mercado occidental.  
- **Cambio estructural:** Auge de ventas físicas entre 2005–2010 y caída posterior asociada a la digitalización del mercado.

---

## 📁 Estructura del Repositorio
├── sql_queries/ # Scripts SQL (vistas y transformaciones)
├── Proyecto_Videojuegos.pbip # Archivo maestro Power BI
├── Proyecto_Videojuegos.Report/ # Definición visual del dashboard
└── README.md # Documentación del proyecto


---

## 🌐 Portafolio y Contacto
Este proyecto forma parte de mi portafolio profesional orientado a análisis de datos e inteligencia de negocios.

🔗 https://victor-gavilan.vercel.app/

**Víctor Manuel Gavilán Riquelme**  
Ingeniero en Informática | Data Analyst