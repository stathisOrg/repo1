package gr.sepanet.runtime;

import io.quarkiverse.cxf.annotation.CXFClient;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import gr.sepanet.runtime.taric.generated.*;

@ApplicationScoped
public class TaricClient {

  @Inject
  @CXFClient("taricGoods")
  GoodsNomenclatureForWs goodsClient;

  public String getGoodsDescription(String goodsCode, String lang) {
    try {
      // 1. Create the Request
      GoodsDescrForWs request = new GoodsDescrForWs();
      request.setGoodsCode("1905000000");
      request.setLanguageCode("el");
      // Reference date is optional, usually we skip it for current date

      // 2. Execute call
      // Method name in the interface matches the <wsdl:operation name="...">
      GoodsDescrForWsResponse response = goodsClient.goodsDescrForWs(request);

      // 3. Extract the Result
      GoodsDescriptionForWsResult result = response.getReturn();

      // Note: Examine 'result' for the specific fields like description
      return result != null ? result.getResult().getData().getDescription() : "No description found";

    } catch (Exception e) {
      return "SOAP Error: " + e.getMessage();
    }
  }
}
