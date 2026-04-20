**Reporte Analítico: Simulador de Gestión de Memoria MMU**  
   
 **Tabla de Contenidos**  
1. [Guía de Ejecución](#anchor-1 "#anchor-1")  
2. [Análisis de Resultados](#anchor-2 "#anchor-2")  
3. [Justificación Técnica del Rendimiento](#anchor-3 "#anchor-3")  
4. [Limitaciones en la Vida Real  
 ![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAnEAAAACCAYAAAA3pIp+AAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAA7EAAAOxAGVKw4bAAAANklEQVR4nO3OMQ2AABAAsSPBCj5fFDpwwIgHRiywEZJWQZeZ2ao9AAD+4lyruzq+ngAA8Nr1AOH4Becqws1iAAAAAElFTkSuQmCC)  
 **Guía de Ejecución**  
   
 Para ejecutar el script en PSeInt, siga los siguientes pasos:](#anchor-4 "#anchor-4")  
5. Abra el software PSeInt.  
6. Asegúrese de que el perfil de lenguaje este configurado como **Personalizado** y verifique que la opción   **"Utilizar indices en arreglos y cadenas en base 0"** se encuentre habilitada. Para activarla: Configurar > Personalizar > habilitar la opción > Guardar.  
7. Copie y pegue el código proporcionado en el editor.  
8. Presione la tecla F9 o el botón **Ejecutar**.  
9. La terminal mostrara automáticamente las tres fases del simulador:  
- Inicialización de RAM  
- Traducción de Direcciones  
- Comparativa de Algoritmos  
 ![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAnEAAAACCAYAAAA3pIp+AAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAA7EAAAOxAGVKw4bAAAANElEQVR4nO3OUQmAABBAsSeIMcSol8GM5hAr+CfClmDLzOzVGQAAf3Gt1VYdH0cAAHjvfgAulwQ+/PA0twAAAABJRU5ErkJggg==)  
 **Análisis de Resultados**  
   
 El simulador proceso una secuencia de **12 referencias de pagina**:  
   
 [1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5]  
   
    
   
 La simulación utilizo **3 marcos de memoria** asignados al proceso de usuario.  
 **Comparativa de Algoritmos**  
   
 | | | |  
   
 |-|-|-|  
   
 | **Algoritmo** |  **Fallos de Pagina** |  **Diferencia respecto al Optimo** |  
   
 | FIFO (First In, First Out) | 9 | +2 |  
   
 | Optimo (OPT) | 7 | referencia |  
   
    
 **FIFO (First In, First Out)**  
   
    
   
  La lógica de reemplazo se basa exclusivamente en la antigüedad de carga. La primera pagina en ingresar a los marcos es la primera en ser expulsada cuando se produce un fallo de pagina y no existen marcos libres. Registro un total de 9 fallos.  
 **Algoritmo Optimo (OPT)**  
   
    
   
  Al producirse un fallo de pagina, el sistema examina la cadena completa de referencias futuras y expulsa la pagina cuya próxima solicitud ocurrirá en el momento mas lejano. Registro un total de 7 fallos, representando una reducción de 2 fallos respecto a FIFO.  
 ![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAnEAAAACCAYAAAA3pIp+AAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAA7EAAAOxAGVKw4bAAAANklEQVR4nO3OMQ2AABAAsSNBCzpfFRoQwYwEZiywEZJWQZeZ2ao9AAD+4lyruzq+ngAA8Nr1AMTNBeIRF+XQAAAAAElFTkSuQmCC)  
 **Justificación Técnica del Rendimiento**  
   
 El algoritmo Optimo supera matemáticamente a FIFO debido a que opera con **conocimiento completo de la secuencia futura de referencias**. Su proceso de decisión sigue la siguiente lógica:  
1. Al producirse un fallo de pagina y los marcos estar completamente ocupados, el algoritmo analiza el resto de la cadena de referencias.  
2. Para cada pagina actualmente cargada en memoria, determina en que posición futura volverá a ser solicitada.  
3. Expulsa la pagina cuya próxima referencia sea la mas lejana en el tiempo.  
   
 Esta estrategia minimiza la probabilidad de necesitar recargar una pagina en el corto plazo, reduciendo la cantidad total de fallos de pagina al valor teóricamente mínimo posible para una secuencia dada.  
 ![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAnEAAAACCAYAAAA3pIp+AAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAA7EAAAOxAGVKw4bAAAANElEQVR4nO3OQQmAABRAsad4EFMY9fewnUms4E2ELcGWmTmrKwAA/uLeqrU6vp4AAPDa/gDzYgM3ZPdzEgAAAABJRU5ErkJggg==)  
 **Limitaciones en la Vida Real**  
   
 A pesar de su optimalidad matemática, el algoritmo Optimo no puede implementarse en sistemas operativos reales por las siguientes razones:  
 **1. Impredictibilidad del comportamiento de los procesos**  
   
 Un sistema operativo real no dispone de información anticipada sobre que aplicaciones ejecutara el usuario ni que datos solicitara un proceso en los instantes siguientes. No existe una secuencia de referencias futura conocida de antemano, por lo que la decisión de reemplazo del algoritmo Optimo no puede calcularse.  
 **2. Sobrecarga de procesamiento inaceptable**  
   
 Incluso si se intentara aproximar el comportamiento futuro mediante el análisis de patrones de uso previos en tiempo real, el costo computacional de analizar continuamente el historial y las proyecciones de acceso a memoria consumiría recursos significativos de CPU, degradando el rendimiento general del sistema.  
 **Conclusión**  
   
 El algoritmo Optimo se emplea exclusivamente como **modelo teórico de referencia (benchmark)**. Su valor radica en establecer el limite inferior de fallos de pagina alcanzable para una secuencia determinada, permitiendo cuantificar que tan próximos se encuentran los algoritmos implementables en producción, como   **LRU (Least Recently Used)** o   **FIFO**, respecto a la perfección teórica.  
