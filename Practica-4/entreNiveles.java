package tp2.ejercicio6;
import tp2.ejercicio1.BinaryTree;

public class Transformacion {
	private BinaryTree<Integer> ab;

	public Transformacion(BinaryTree<Integer> ab) {
		this.ab=ab;
	}
	
	public BinaryTree<Integer> suma(){
        if (ab == null) {
            return null;
        }
        
		BinaryTree<Integer> T=new BinaryTree<Integer>();
		suma(ab,T);
		return T;
	}
	
	private void suma(BinaryTree<Integer> og,BinaryTree<Integer> T){//og=original, T=Transformado
		T.setData(calcularSuma(og.getLeftChild()) + calcularSuma(og.getRightChild())); // le pongo la sumatoria de los subarboles izq y der del arbol original
		//hago lo mismo con el proximo nodo
        if(og.hasLeftChild()){
            BinaryTree<Integer> auxL=new BinaryTree<Integer>();// creo un nuevo nodo
            T.addLeftChild(auxL);                            // lo asigno como hijo izquierdo del nodo del arbol transformado
            suma(og.getLeftChild(), T.getLeftChild());       // llamo a hacer el mismo proceso en este 
        }
        if(og.hasRightChild()){
            BinaryTree<Integer> auxR=new BinaryTree<Integer>();
            T.addRightChild(auxR);
            suma(og.getRightChild(),T.getRightChild());
        }
	}
	
	private int calcularSuma(BinaryTree<Integer> ab) {
        if (ab == null) {
	        return 0; // Si el Ã¡rbol es nulo, la suma es 0
        }

        int suma = ab.getData();
        if (ab.hasLeftChild()) {
            suma += calcularSuma(ab.getLeftChild());
        }
        if (ab.hasRightChild()) {
            suma += calcularSuma(ab.getRightChild());
        }
        return suma;
	}	
}
