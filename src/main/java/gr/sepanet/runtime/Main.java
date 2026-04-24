/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package gr.sepanet.runtime;

/**
 * $Id: Main.java 1361 2026-02-03 22:26:29Z rouvas $
 *
 * @author erouvas
 */
import io.quarkus.runtime.Quarkus;
import io.quarkus.runtime.QuarkusApplication;
import io.quarkus.runtime.annotations.QuarkusMain;
import jakarta.inject.Inject;

@QuarkusMain
public class Main implements QuarkusApplication {

  @Inject
  TaricClient taricClient; // Your SOAP client

  @Override
  public int run(String... args) throws Exception {
    System.out.println("--- Starting TARIC SOAP Request ---");

    // Simple argument validation
    if (args.length < 1) {
      System.err.println("Usage: java -jar taric-app.jar <goodsCode> [language]");
      System.err.println("Example: java -jar taric-app.jar 1905000000 EL");
      return 1; // Exit with error code
    }

    String code = args[0];
    String lang = (args.length > 1) ? args[1] : "EL"; // Default to EL

    // Execute your logic
    System.out.printf("--- Requesting description for: %s (%s) ---%n", code, lang);

    String description = taricClient.getGoodsDescription(code, lang);

    System.out.println("Result: " + description);
    System.out.println("--- Task Finished ---");

    // Return 0 to indicate successful completion and exit
    return 0;
  }

  // Optional: Standard main method to allow running directly from an IDE
  public static void main(String... args) {
    Quarkus.run(Main.class, args);
  }
}
