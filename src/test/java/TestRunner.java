import com.intuit.karate.junit5.Karate;

class TestRunner {

    @Karate.Test
    Karate suite() {
        return Karate.run(
                "classpath:getInventory.feature",
                "classpath:getFilteredResults.feature",
                "classpath:addNewItem.feature",
                "classpath:addNewItemsNoDuplicates.feature",
                "classpath:addNewItemMissingInformation.feature",
                "classpath:addNewItemAndValidate.feature"
        );
    }

}