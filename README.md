# Reporte Analitico: Simulador de Gestion de Memoria MMU

## Tabla de Contenidos

1. [Guia de Ejecucion](#guia-de-ejecucion)
2. [Analisis de Resultados](#analisis-de-resultados)
3. [Justificacion Tecnica del Rendimiento](#justificacion-tecnica-del-rendimiento)
4. [Limitaciones en la Vida Real](#limitaciones-en-la-vida-real)

---

## Guia de Ejecucion

Para ejecutar el script en PSeInt, siga los siguientes pasos:

1. Abra el software PSeInt.
2. Asegurese de que el perfil de lenguaje este configurado como **Personalizado** y verifique que la opcion **"Utilizar indices en arreglos y cadenas en base 0"** se encuentre habilitada. Para activarla: `Configurar > Personalizar > habilitar la opcion > Guardar`.
3. Copie y pegue el codigo proporcionado en el editor.
4. Presione la tecla `F9` o el boton **Ejecutar**.
5. La terminal mostrara automaticamente las tres fases del simulador:
   - Inicializacion de RAM
   - Traduccion de Direcciones
   - Comparativa de Algoritmos

---

## Analisis de Resultados

El simulador proceso una secuencia de **12 referencias de pagina**:

```
[1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5]
```

La simulacion utilizo **3 marcos de memoria** asignados al proceso de usuario.

### Comparativa de Algoritmos

| Algoritmo | Fallos de Pagina | Diferencia respecto al Optimo |
|-----------|-----------------|-------------------------------|
| FIFO (First In, First Out) | 9 | +2 |
| Optimo (OPT) | 7 | referencia |

**FIFO (First In, First Out)**
La logica de reemplazo se basa exclusivamente en la antiguedad de carga. La primera pagina en ingresar a los marcos es la primera en ser expulsada cuando se produce un fallo de pagina y no existen marcos libres. Registro un total de 9 fallos.

**Algoritmo Optimo (OPT)**
Al producirse un fallo de pagina, el sistema examina la cadena completa de referencias futuras y expulsa la pagina cuya proxima solicitud ocurrira en el momento mas lejano. Registro un total de 7 fallos, representando una reduccion de 2 fallos respecto a FIFO.

---

## Justificacion Tecnica del Rendimiento

El algoritmo Optimo supera matematicamente a FIFO debido a que opera con **conocimiento completo de la secuencia futura de referencias**. Su proceso de decision sigue la siguiente logica:

1. Al producirse un fallo de pagina y los marcos estar completamente ocupados, el algoritmo analiza el resto de la cadena de referencias.
2. Para cada pagina actualmente cargada en memoria, determina en que posicion futura volvera a ser solicitada.
3. Expulsa la pagina cuya proxima referencia sea la mas lejana en el tiempo.

Esta estrategia minimiza la probabilidad de necesitar recargar una pagina en el corto plazo, reduciendo la cantidad total de fallos de pagina al valor teoricamente minimo posible para una secuencia dada.

---

## Limitaciones en la Vida Real

A pesar de su optimalidad matematica, el algoritmo Optimo no puede implementarse en sistemas operativos reales por las siguientes razones:

**1. Impredictibilidad del comportamiento de los procesos**

Un sistema operativo real no dispone de informacion anticipada sobre que aplicaciones ejecutara el usuario ni que datos solicitara un proceso en los instantes siguientes. No existe una secuencia de referencias futura conocida de antemano, por lo que la decision de reemplazo del algoritmo Optimo no puede calcularse.

**2. Sobrecarga de procesamiento inaceptable**

Incluso si se intentara aproximar el comportamiento futuro mediante el análisis de patrones de uso previos en tiempo real, el costo computacional de analizar continuamente el historial y las proyecciones de acceso a memoria consumiría recursos significativos de CPU, degradando el rendimiento general del sistema. 

### Conclusion

El algoritmo Optimo se emplea exclusivamente como **modelo teorico de referencia (benchmark)**. Su valor radica en establecer el limite inferior de fallos de pagina alcanzable para una secuencia determinada, permitiendo cuantificar que tan proximos se encuentran los algoritmos implementables en produccion, como **LRU (Least Recently Used)** o **FIFO**, respecto a la perfeccion teorica.
