//importe esta libreria para poder usar el input y output
import "dart:io";
//importe esta libreria para poder utilizar el pow, es decir la potencia
import "dart:math";
void main(List<String> args) {


print("-Calculadora de área de un poligono (regla de Sarrus)-\n");
  try {
    //pedirle al usuario ingresar X1 y Y1 del primer vertice
stdout.write("ingresa la cordenada X1: ");




int x1 =  int.parse(stdin.readLineSync()!);
stdout.write("ingresa la cordenada Y1: ");
int y1=  int.parse(stdin.readLineSync()!);
stdout.write("vertice 1:\n ");  
print("(${x1.toStringAsFixed(0)},${y1.toStringAsFixed(0)})\n");  

//pedirle al usuario ingresar X2 y Y2 del segundo vertice
stdout.write("ingresa la cordenada X2: ");
int x2 =  int.parse(stdin.readLineSync()!);
stdout.write("ingresa la cordenada Y2: ");
int y2=  int.parse(stdin.readLineSync()!);
stdout.write("vertice 2:\n ");  
print("(${x2.toStringAsFixed(0)},${y2.toStringAsFixed(0)})\n");  

//pedirle al usuario ingresar X3 y Y3 del tercer vertice
stdout.write("ingresa la cordenada X3: ");
int x3 = int.parse(stdin.readLineSync()!);
stdout.write("ingresa la cordenada Y3: ");
int y3=  int.parse(stdin.readLineSync()!);
stdout.write("vertice 3:\n ");  
print("(${x3.toStringAsFixed(0)},${y3.toStringAsFixed(0)})\n");  


//mostrar al usuario la matriz con los datos que el usuario ingreso
stdout.write("Tu matriz 3x3 es: \n");
print("[$x1,$y1,1]");   //x1,y1,1,x1,y1
print("[$x2,$y2,1]");   //x2,y2,1,x2,y2
print("[$x3,$y3,1] \n");//x3,y3,1,x3,y3



//multiplicacion diagonal de izquierda a derecha:
int multIzquierdaDerecha1 = 1 * y2 * x3;
int multIzquierdaDerecha2 = x1 * 1 * y3;
int multIzquierdaDerecha3 = y1 * x2 * 1;
int suma1 = multIzquierdaDerecha1 + multIzquierdaDerecha2 + multIzquierdaDerecha3;


//multiplicacion diagonal de derecha a izquierda:
int multDerechaIzquierda1 = x1 * y2 * 1;
int multDerechaIzquierda2 = y1 * 1 * x3;
int multDerechaIzquierda3 = 1 * x2 * y3;
int suma2 = multDerechaIzquierda1 + multDerechaIzquierda2 + multDerechaIzquierda3;

//sumar las sumas de ambas:
int totalSuma = suma1 - suma2;
double area = totalSuma.abs() /2;
print("El area del poligono es $area unidades² \n ");


//perimetro
//aplicar la formula sqrt = raiz cuadrada
double ladoAB = sqrt(pow(x2-x1, 2)+ pow(y2-y1, 2));
ladoAB = double.parse(ladoAB.toStringAsFixed(2));


double ladoBC =sqrt(pow(x3-x2, 2)+ pow(y3-y2, 2));
ladoBC = double.parse(ladoBC.toStringAsFixed(2));

double ladoCA = sqrt(pow(x1-x3, 2)+ pow(y1-y3, 2));
ladoCA=double.parse(ladoCA.toStringAsFixed(2));

//el perimetro sera el total del resultado que dio de los 3 lados
double perimetro = ladoAB + ladoBC + ladoCA;

//mostrar al usuario el resultado del perimetro
print("El perimetro es $perimetro u \n");

//try catch lo utilice para cuando el usuario ingrese una letra en vez de un numero 
//el error que muestre no sea el de siempre, sino un texto en especifico que escribas, en mi caso:
} catch (e) {
stdout.write("ERROR, ingresa un numero entero.\n"); {

}
}

}