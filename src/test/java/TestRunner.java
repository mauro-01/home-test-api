import com.intuit.karate.junit5.Karate;

class TestRunner {

    @Karate.Test
    Karate suite() {
        return Karate.run(
                "classpath:tests/getInventory.feature",
                "classpath:tests/getFilteredResults.feature",
                "classpath:tests/addNewItem.feature",
                "classpath:tests/addNewItemsNoDuplicates.feature",
                "classpath:tests/addNewItemMissingInformation.feature",
                "classpath:tests/addNewItemAndValidate.feature"
        );
    }

}