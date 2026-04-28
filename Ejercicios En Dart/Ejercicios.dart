import 'dart:io';
import 'dart:math';

// 1. Área de un círculo
class Ej1 {
void ejecutar() {
stdout.write("Radio: ");
double r = double.parse(stdin.readLineSync()!);
print("Área: ${pi * r * r}");
}
}

// 2. Celsius a Fahrenheit
class Ej2 {
void ejecutar() {
stdout.write("Celsius: ");
double c = double.parse(stdin.readLineSync()!);
print("Fahrenheit: ${(c * 9 / 5) + 32}");
}
}

// 3. Par o impar
class Ej3 {
void ejecutar() {
stdout.write("Número: ");
int n = int.parse(stdin.readLineSync()!);
print(n % 2 == 0 ? "Par" : "Impar");
}
}

// 4. Edad
class Ej4 {
void ejecutar() {
stdout.write("Nombre: ");
String nombre = stdin.readLineSync()!;
stdout.write("Año nacimiento: ");
int anio = int.parse(stdin.readLineSync()!);
int edad = DateTime.now().year - anio;
print("$nombre tiene $edad años");
}
}

// 5. Descuento
class Ej5 {
void ejecutar() {
stdout.write("Precio: ");
double p = double.parse(stdin.readLineSync()!);
print("Final: ${p * 0.85}");
}
}

// 6. Promedio
class Ej6 {
void ejecutar() {
List<double> notas = [];
for (int i = 0; i < 3; i++) {
stdout.write("Nota ${i + 1}: ");
notas.add(double.parse(stdin.readLineSync()!));
}
print("Promedio: ${notas.reduce((a, b) => a + b) / 3}");
}
}

// 7. Calculadora
class Ej7 {
void ejecutar() {
stdout.write("a: ");
double a = double.parse(stdin.readLineSync()!);
stdout.write("b: ");
double b = double.parse(stdin.readLineSync()!);
stdout.write("Operación (+ - * /): ");
String op = stdin.readLineSync()!;
switch (op) {
case '+':
print(a + b);
break;
case '-':
print(a - b);
break;
case '*':
print(a * b);
break;
case '/':
print(a / b);
break;
}
}
}

// 8. Login
class Ej8 {
void ejecutar() {
stdout.write("Usuario: ");
String u = stdin.readLineSync()!;
stdout.write("Clave: ");
String p = stdin.readLineSync()!;
print(u == "admin" && p == "1234" ? "Acceso" : "Denegado");
}
}

// 9. Día semana
class Ej9 {
void ejecutar() {
stdout.write("Número (1-7): ");
int d = int.parse(stdin.readLineSync()!);
List dias = ["Lun","Mar","Mié","Jue","Vie","Sáb","Dom"];
print(dias[d - 1]);
}
}

// 10. Factorial
class Ej10 {
void ejecutar() {
stdout.write("Número: ");
int n = int.parse(stdin.readLineSync()!);
int f = 1;
for (int i = 1; i <= n; i++) f *= i;
print("Factorial: $f");
}
}

// 11. Suma naturales
class Ej11 {
void ejecutar() {
stdout.write("n: ");
int n = int.parse(stdin.readLineSync()!);
int suma = 0;
for (int i = 1; i <= n; i++) suma += i;
print("Suma: $suma");
}
}

// 12. Tabla multiplicar
class Ej12 {
void ejecutar() {
stdout.write("Número: ");
int n = int.parse(stdin.readLineSync()!);
for (int i = 1; i <= 10; i++) {
print("$n x $i = ${n * i}");
}
}
}

// 13. Invertir cadena
class Ej13 {
void ejecutar() {
stdout.write("Texto: ");
String t = stdin.readLineSync()!;
print(t.split('').reversed.join());
}
}

// 14. Vocales
class Ej14 {
void ejecutar() {
stdout.write("Texto: ");
String t = stdin.readLineSync()!;
int c = t.replaceAll(RegExp(r'[^aeiouAEIOU]'), '').length;
print("Vocales: $c");
}
}

// 15. Moneda
class Ej15 {
void ejecutar() {
stdout.write("USD: ");
double usd = double.parse(stdin.readLineSync()!);
print("C$usd${usd * 36.5}");
}
}

// 16. Salario
class Ej16 {
void ejecutar() {
stdout.write("Salario: ");
double s = double.parse(stdin.readLineSync()!);
double inss = s * 0.07;
double ir = s * 0.10;
print("Neto: ${s - inss - ir}");
}
}

// 17. IMC
class Ej17 {
void ejecutar() {
stdout.write("Peso: ");
double p = double.parse(stdin.readLineSync()!);
stdout.write("Altura: ");
double a = double.parse(stdin.readLineSync()!);
double imc = p / (a * a);
print("IMC: $imc");
}
}

// 18. Mayor
class Ej18 {
void ejecutar() {
List<int> n = [];
for (int i = 0; i < 3; i++) {
stdout.write("Número: ");
n.add(int.parse(stdin.readLineSync()!));
}
print("Mayor: ${n.reduce(max)}");
}
}

// 19. Email
class Ej19 {
void ejecutar() {
stdout.write("Nombre: ");
String n = stdin.readLineSync()!;
print("${n.toLowerCase()}@correo.com");
}
}

// 20. Password
class Ej20 {
void ejecutar() {
stdout.write("Clave: ");
String p = stdin.readLineSync()!;
print(p.length >= 8 ? "Válida" : "Corta");
}
}

// 21. Interés
class Ej21 {
void ejecutar() {
stdout.write("P: ");
double p = double.parse(stdin.readLineSync()!);
stdout.write("R: ");
double r = double.parse(stdin.readLineSync()!);
stdout.write("T: ");
double t = double.parse(stdin.readLineSync()!);
print("Interés: ${p * r * t}");
}
}

// 22. Días año
class Ej22 {
void ejecutar() {
DateTime inicio = DateTime(DateTime.now().year, 1, 1);
int dias = DateTime.now().difference(inicio).inDays;
print("Días: $dias");
}
}

// 23. ToDo
class Ej23 {
void ejecutar() {
List<String> tareas = [];
tareas.add("Estudiar");
tareas.add("Programar");
print(tareas);
}
}

// 24. Buscar lista
class Ej24 {
void ejecutar() {
List<String> l = ["a","b","c"];
stdout.write("Buscar: ");
String x = stdin.readLineSync()!;
print(l.contains(x));
}
}

// 25. Minutos a horas
class Ej25 {
void ejecutar() {
stdout.write("Minutos: ");
int m = int.parse(stdin.readLineSync()!);
print("${m ~/ 60}h ${m % 60}m");
}
}

// 26. Hipotenusa
class Ej26 {
void ejecutar() {
stdout.write("a: ");
double a = double.parse(stdin.readLineSync()!);
stdout.write("b: ");
double b = double.parse(stdin.readLineSync()!);
print("c: ${sqrt(a*a + b*b)}");
}
}

// 27. Contar palabras
class Ej27 {
void ejecutar() {
stdout.write("Texto: ");
String t = stdin.readLineSync()!;
print("Palabras: ${t.split(' ').length}");
}
}

// 28. Cajero
class Ej28 {
void ejecutar() {
double saldo = 1000;
stdout.write("Retiro: ");
double r = double.parse(stdin.readLineSync()!);
print(r <= saldo ? "Nuevo saldo: ${saldo - r}" : "Fondos insuficientes");
}
}

// 29. Bisiesto
class Ej29 {
void ejecutar() {
stdout.write("Año: ");
int y = int.parse(stdin.readLineSync()!);
print((y % 4 == 0 && y % 100 != 0) || y % 400 == 0 ? "Bisiesto" : "No");
}
}

// 30. Formato fecha
class Ej30 {
void ejecutar() {
stdout.write("Fecha (YYYY-MM-DD): ");
String f = stdin.readLineSync()!;
List p = f.split("-");
print("${p[2]}/${p[1]}/${p[0]}");
}
}

void main() {
Ej1().ejecutar(); // Cambia aquí el ejercicio que quieras probar
}
