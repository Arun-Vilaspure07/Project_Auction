/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package db;

public class Test
{
    public static void main(String[] args)
    {
        int a=10;
        int b=20;
        System.out.println("Before A B Values");
        System.out.println("A = "+a+"  B = "+b);
        a=a+b;
        b=a-b;
        a=a-b;
        System.out.println("After A B Values");
        System.out.println("A = "+a+"  B = "+b);
        
        
        
    }
}
