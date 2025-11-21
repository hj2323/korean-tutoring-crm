public with sharing class AccountTimezoneAutoFinder {
    public AccountTimezoneAutoFinder() {

        public static void updateTimezoneFromLocation(List<Account> newList){

            // 1. Country of Residence(Timezone picklist) 가져오기
            Schema.DescribeFieldResult tzv = Account.Country_of_Residence__c.getDescribe();
            // get matadata( setting information of Account.Country_of_Residence__c)
            List<Schema.PicklistEntry> tzvVals = tzv.getPicklistValues();
            // get actually picklist value from country of residence field

            // Picklist values 를 소문자로 전처리한 Map ( in order to improve matching speed )
            Map<String, String> lowerPickMap = new Map<String, String>();
            // declare Map. Map<Keytype, valueType> in here Map<lowercase picklist string, original picklist string>
            //비유: Map은 전화번호부처럼 키(이름)로 값(전화번호)을 바로 찾을 수 있게 해주는 자료구조입니다.
            for( Schema.PicklistEntry p : tzvVals ) {
                lowerPickMap.put(p.getValue().toLowerCase(), p.getValue());
            }

            for(Account acc : new List){

                if (acc.Location__c == null) continue;

                String locationLower = acc.Location__c.toLowerCase();

                // 2) Picklist 값 중 Location에 포함된 문자열이 있는지 탐색
                for (String tzLower : lowerPickMap.keySet()) {
                    //Map에 저장된 모든 키(=소문자화된 picklist 값) 를 하나씩 순회합니다. 
                    //keySet()은 Map에 들어있는 모든 키를 Set(집합)으로 반환합니다.

                        // 예: tzLower = "america/los_angeles"
                    // 여기서 "los" 또는 "angeles" 등을 포함하면 매칭
                    if (locationLower.contains(extractCity(tzLower))) {
                        acc.Country_of_Residence__c = lowerPickMap.get(tzLower);
                        break;
                    } // end of if

                } // end of for
            } // end of for

        } // end of updateTimezoneFromLocation

        // "america/los_angeles" → "los angeles"
        private static String extractCity(String tzLower) {
            if (tzLower.contains('/')) {
                String city = tzLower.split('/')[1];
                return city.replace('_', ' ');
            }
            return tzLower;
        }


    }
}