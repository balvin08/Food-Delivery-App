package com.food.utility;

import java.util.List;
import java.util.Scanner;

import com.food.DAOImplemention.RestaurantDAO_IMP;
import com.food.Model.Restaurant;

public class Launch {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);
        RestaurantDAO_IMP dao = new RestaurantDAO_IMP();

        char choice;

        do {

            System.out.println("\n========== RESTAURANT MENU ==========");
            System.out.println("1. Add Restaurant");
            System.out.println("2. Get Restaurant");
            System.out.println("3. Update Restaurant");
            System.out.println("4. Delete Restaurant");
            System.out.println("5. Display All Restaurants");
            System.out.print("Enter Your Choice: ");

            int option = sc.nextInt();
            sc.nextLine();

            switch (option) {

            case 1:

                System.out.print("Enter Restaurant Name: ");
                String name = sc.nextLine();

                System.out.print("Enter Cuisine Type: ");
                String cuisine = sc.nextLine();

                System.out.print("Enter Delivery Time: ");
                int delivery = sc.nextInt();
                sc.nextLine();

                System.out.print("Enter Address: ");
                String address = sc.nextLine();

                System.out.print("Enter Rating: ");
                float rating = sc.nextFloat();
                sc.nextLine();

                System.out.print("Enter Image Path: ");
                String image = sc.nextLine();

                Restaurant r = new Restaurant(0, name, cuisine, delivery, address, rating, image);

                dao.addRestaurant(r);
                break;

            case 2:

                System.out.print("Enter Restaurant ID: ");
                int id = sc.nextInt();

                Restaurant restaurant = dao.getRestaurant(id);

                if (restaurant != null) {
                    System.out.println("\nRestaurant Details");
                    System.out.println(restaurant);
                } else {
                    System.out.println("Restaurant Not Found.");
                }

                break;

            case 3:

                System.out.print("Enter Restaurant ID: ");
                int updateId = sc.nextInt();
                sc.nextLine();

                Restaurant res = dao.getRestaurant(updateId);

                if (res != null) {

                    System.out.println("\nCurrent Details");
                    System.out.println(res);

                    System.out.print("Enter New Restaurant Name: ");
                    res.setResName(sc.nextLine());

                    System.out.print("Enter New Cuisine Type: ");
                    res.setCuisineType(sc.nextLine());

                    System.out.print("Enter New Delivery Time: ");
                    res.setDeliveryTime(sc.nextInt());
                    sc.nextLine();

                    System.out.print("Enter New Address: ");
                    res.setAddress(sc.nextLine());

                    System.out.print("Enter New Rating: ");
                    res.setRating(sc.nextFloat());
                    sc.nextLine();

                    System.out.print("Enter New Image Path: ");
                    res.setImage(sc.nextLine());

                    dao.updateRestaurant(res);

                    System.out.println("Restaurant Updated Successfully.");

                } else {

                    System.out.println("Restaurant Not Found.");

                }

                break;

            case 4:

                System.out.print("Enter Restaurant ID: ");
                int deleteId = sc.nextInt();

                dao.deleteRestaurant(deleteId);

                break;

            case 5:

                List<Restaurant> list = dao.getAllRestaurant();

                if (list.isEmpty()) {

                    System.out.println("No Restaurants Found.");

                } else {

                    System.out.println("\n========== ALL RESTAURANTS ==========");

                    for (Restaurant rest : list) {
                        System.out.println(rest);
                    }
                }

                break;

            default:

                System.out.println("Invalid Choice!");

            }

            System.out.print("\nDo you want to perform another operation? (Y/N): ");
            choice = sc.next().charAt(0);
            sc.nextLine();

        } while (choice == 'Y' || choice == 'y');

        System.out.println("\nThank You! Visit Again.");

        sc.close();
    }
}