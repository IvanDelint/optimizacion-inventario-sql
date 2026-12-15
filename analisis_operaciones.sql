import pandas as pd
import matplotlib.pyplot as plt

# 1. Cargar datos
df = pd.read_csv('clientes_churn.csv')

# 2. Métricas generales
tasa_cancelacion = (df['cancelo'] == 'Si').mean() * 100
print(f"Tasa general de cancelación: {tasa_cancelacion:.1f}%\n")

# 3. Comparativa entre clientes que cancelan vs. los que se quedan
resumen = df.groupby('cancelo')[['meses_antiguedad', 'pago_mensual', 'tickets_soporte']].mean()
print("Promedios por estado de cancelación:")
print(resumen.round(2))

# 4. Generar gráfico de tickets de soporte vs cancelación
plt.figure(figsize=(6, 4))
resumen['tickets_soporte'].plot(kind='bar', color=['#2E86AB', '#E63946'])
plt.title('Promedio de Tickets de Soporte vs. Cancelación')
plt.xlabel('¿Canceló el servicio?')
plt.ylabel('Tickets de soporte promedio')
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig('grafica_tickets_churn.png')
print("\nGráfica guardada como 'grafica_tickets_churn.png'")
