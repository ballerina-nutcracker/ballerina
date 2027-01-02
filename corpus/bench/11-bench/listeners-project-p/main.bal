// Copyright (c) 2027, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

import ballerina/io;

import listeners.events;

type EventListener object {
    public function attach(service object {} svc, string[]|string? attachPoint = ()) returns error?;
    public function detach(service object {} svc) returns error?;
    public function 'start() returns error?;
    public function gracefulStop() returns error?;
    public function immediateStop() returns error?;
};

listener EventListener first0 = new events:SimpleListener();
listener EventListener second0 = new events:SimpleListener();

service /api0 on first0, second0 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first1 = new events:SimpleListener();
listener EventListener second1 = new events:SimpleListener();

service /api1 on first1, second1 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first2 = new events:SimpleListener();
listener EventListener second2 = new events:SimpleListener();

service /api2 on first2, second2 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first3 = new events:SimpleListener();
listener EventListener second3 = new events:SimpleListener();

service /api3 on first3, second3 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first4 = new events:SimpleListener();
listener EventListener second4 = new events:SimpleListener();

service /api4 on first4, second4 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first5 = new events:SimpleListener();
listener EventListener second5 = new events:SimpleListener();

service /api5 on first5, second5 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first6 = new events:SimpleListener();
listener EventListener second6 = new events:SimpleListener();

service /api6 on first6, second6 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first7 = new events:SimpleListener();
listener EventListener second7 = new events:SimpleListener();

service /api7 on first7, second7 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first8 = new events:SimpleListener();
listener EventListener second8 = new events:SimpleListener();

service /api8 on first8, second8 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first9 = new events:SimpleListener();
listener EventListener second9 = new events:SimpleListener();

service /api9 on first9, second9 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first10 = new events:SimpleListener();
listener EventListener second10 = new events:SimpleListener();

service /api10 on first10, second10 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first11 = new events:SimpleListener();
listener EventListener second11 = new events:SimpleListener();

service /api11 on first11, second11 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first12 = new events:SimpleListener();
listener EventListener second12 = new events:SimpleListener();

service /api12 on first12, second12 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first13 = new events:SimpleListener();
listener EventListener second13 = new events:SimpleListener();

service /api13 on first13, second13 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first14 = new events:SimpleListener();
listener EventListener second14 = new events:SimpleListener();

service /api14 on first14, second14 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first15 = new events:SimpleListener();
listener EventListener second15 = new events:SimpleListener();

service /api15 on first15, second15 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first16 = new events:SimpleListener();
listener EventListener second16 = new events:SimpleListener();

service /api16 on first16, second16 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first17 = new events:SimpleListener();
listener EventListener second17 = new events:SimpleListener();

service /api17 on first17, second17 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first18 = new events:SimpleListener();
listener EventListener second18 = new events:SimpleListener();

service /api18 on first18, second18 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first19 = new events:SimpleListener();
listener EventListener second19 = new events:SimpleListener();

service /api19 on first19, second19 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first20 = new events:SimpleListener();
listener EventListener second20 = new events:SimpleListener();

service /api20 on first20, second20 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first21 = new events:SimpleListener();
listener EventListener second21 = new events:SimpleListener();

service /api21 on first21, second21 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first22 = new events:SimpleListener();
listener EventListener second22 = new events:SimpleListener();

service /api22 on first22, second22 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first23 = new events:SimpleListener();
listener EventListener second23 = new events:SimpleListener();

service /api23 on first23, second23 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first24 = new events:SimpleListener();
listener EventListener second24 = new events:SimpleListener();

service /api24 on first24, second24 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first25 = new events:SimpleListener();
listener EventListener second25 = new events:SimpleListener();

service /api25 on first25, second25 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first26 = new events:SimpleListener();
listener EventListener second26 = new events:SimpleListener();

service /api26 on first26, second26 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first27 = new events:SimpleListener();
listener EventListener second27 = new events:SimpleListener();

service /api27 on first27, second27 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first28 = new events:SimpleListener();
listener EventListener second28 = new events:SimpleListener();

service /api28 on first28, second28 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first29 = new events:SimpleListener();
listener EventListener second29 = new events:SimpleListener();

service /api29 on first29, second29 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first30 = new events:SimpleListener();
listener EventListener second30 = new events:SimpleListener();

service /api30 on first30, second30 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first31 = new events:SimpleListener();
listener EventListener second31 = new events:SimpleListener();

service /api31 on first31, second31 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first32 = new events:SimpleListener();
listener EventListener second32 = new events:SimpleListener();

service /api32 on first32, second32 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first33 = new events:SimpleListener();
listener EventListener second33 = new events:SimpleListener();

service /api33 on first33, second33 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first34 = new events:SimpleListener();
listener EventListener second34 = new events:SimpleListener();

service /api34 on first34, second34 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first35 = new events:SimpleListener();
listener EventListener second35 = new events:SimpleListener();

service /api35 on first35, second35 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first36 = new events:SimpleListener();
listener EventListener second36 = new events:SimpleListener();

service /api36 on first36, second36 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first37 = new events:SimpleListener();
listener EventListener second37 = new events:SimpleListener();

service /api37 on first37, second37 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first38 = new events:SimpleListener();
listener EventListener second38 = new events:SimpleListener();

service /api38 on first38, second38 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first39 = new events:SimpleListener();
listener EventListener second39 = new events:SimpleListener();

service /api39 on first39, second39 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first40 = new events:SimpleListener();
listener EventListener second40 = new events:SimpleListener();

service /api40 on first40, second40 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first41 = new events:SimpleListener();
listener EventListener second41 = new events:SimpleListener();

service /api41 on first41, second41 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first42 = new events:SimpleListener();
listener EventListener second42 = new events:SimpleListener();

service /api42 on first42, second42 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first43 = new events:SimpleListener();
listener EventListener second43 = new events:SimpleListener();

service /api43 on first43, second43 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first44 = new events:SimpleListener();
listener EventListener second44 = new events:SimpleListener();

service /api44 on first44, second44 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first45 = new events:SimpleListener();
listener EventListener second45 = new events:SimpleListener();

service /api45 on first45, second45 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first46 = new events:SimpleListener();
listener EventListener second46 = new events:SimpleListener();

service /api46 on first46, second46 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first47 = new events:SimpleListener();
listener EventListener second47 = new events:SimpleListener();

service /api47 on first47, second47 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first48 = new events:SimpleListener();
listener EventListener second48 = new events:SimpleListener();

service /api48 on first48, second48 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first49 = new events:SimpleListener();
listener EventListener second49 = new events:SimpleListener();

service /api49 on first49, second49 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first50 = new events:SimpleListener();
listener EventListener second50 = new events:SimpleListener();

service /api50 on first50, second50 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first51 = new events:SimpleListener();
listener EventListener second51 = new events:SimpleListener();

service /api51 on first51, second51 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first52 = new events:SimpleListener();
listener EventListener second52 = new events:SimpleListener();

service /api52 on first52, second52 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first53 = new events:SimpleListener();
listener EventListener second53 = new events:SimpleListener();

service /api53 on first53, second53 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first54 = new events:SimpleListener();
listener EventListener second54 = new events:SimpleListener();

service /api54 on first54, second54 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first55 = new events:SimpleListener();
listener EventListener second55 = new events:SimpleListener();

service /api55 on first55, second55 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first56 = new events:SimpleListener();
listener EventListener second56 = new events:SimpleListener();

service /api56 on first56, second56 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first57 = new events:SimpleListener();
listener EventListener second57 = new events:SimpleListener();

service /api57 on first57, second57 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first58 = new events:SimpleListener();
listener EventListener second58 = new events:SimpleListener();

service /api58 on first58, second58 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first59 = new events:SimpleListener();
listener EventListener second59 = new events:SimpleListener();

service /api59 on first59, second59 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first60 = new events:SimpleListener();
listener EventListener second60 = new events:SimpleListener();

service /api60 on first60, second60 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first61 = new events:SimpleListener();
listener EventListener second61 = new events:SimpleListener();

service /api61 on first61, second61 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first62 = new events:SimpleListener();
listener EventListener second62 = new events:SimpleListener();

service /api62 on first62, second62 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first63 = new events:SimpleListener();
listener EventListener second63 = new events:SimpleListener();

service /api63 on first63, second63 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first64 = new events:SimpleListener();
listener EventListener second64 = new events:SimpleListener();

service /api64 on first64, second64 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first65 = new events:SimpleListener();
listener EventListener second65 = new events:SimpleListener();

service /api65 on first65, second65 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first66 = new events:SimpleListener();
listener EventListener second66 = new events:SimpleListener();

service /api66 on first66, second66 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first67 = new events:SimpleListener();
listener EventListener second67 = new events:SimpleListener();

service /api67 on first67, second67 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first68 = new events:SimpleListener();
listener EventListener second68 = new events:SimpleListener();

service /api68 on first68, second68 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first69 = new events:SimpleListener();
listener EventListener second69 = new events:SimpleListener();

service /api69 on first69, second69 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first70 = new events:SimpleListener();
listener EventListener second70 = new events:SimpleListener();

service /api70 on first70, second70 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first71 = new events:SimpleListener();
listener EventListener second71 = new events:SimpleListener();

service /api71 on first71, second71 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first72 = new events:SimpleListener();
listener EventListener second72 = new events:SimpleListener();

service /api72 on first72, second72 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first73 = new events:SimpleListener();
listener EventListener second73 = new events:SimpleListener();

service /api73 on first73, second73 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first74 = new events:SimpleListener();
listener EventListener second74 = new events:SimpleListener();

service /api74 on first74, second74 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first75 = new events:SimpleListener();
listener EventListener second75 = new events:SimpleListener();

service /api75 on first75, second75 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first76 = new events:SimpleListener();
listener EventListener second76 = new events:SimpleListener();

service /api76 on first76, second76 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first77 = new events:SimpleListener();
listener EventListener second77 = new events:SimpleListener();

service /api77 on first77, second77 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first78 = new events:SimpleListener();
listener EventListener second78 = new events:SimpleListener();

service /api78 on first78, second78 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first79 = new events:SimpleListener();
listener EventListener second79 = new events:SimpleListener();

service /api79 on first79, second79 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first80 = new events:SimpleListener();
listener EventListener second80 = new events:SimpleListener();

service /api80 on first80, second80 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first81 = new events:SimpleListener();
listener EventListener second81 = new events:SimpleListener();

service /api81 on first81, second81 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first82 = new events:SimpleListener();
listener EventListener second82 = new events:SimpleListener();

service /api82 on first82, second82 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first83 = new events:SimpleListener();
listener EventListener second83 = new events:SimpleListener();

service /api83 on first83, second83 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first84 = new events:SimpleListener();
listener EventListener second84 = new events:SimpleListener();

service /api84 on first84, second84 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first85 = new events:SimpleListener();
listener EventListener second85 = new events:SimpleListener();

service /api85 on first85, second85 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first86 = new events:SimpleListener();
listener EventListener second86 = new events:SimpleListener();

service /api86 on first86, second86 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first87 = new events:SimpleListener();
listener EventListener second87 = new events:SimpleListener();

service /api87 on first87, second87 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first88 = new events:SimpleListener();
listener EventListener second88 = new events:SimpleListener();

service /api88 on first88, second88 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first89 = new events:SimpleListener();
listener EventListener second89 = new events:SimpleListener();

service /api89 on first89, second89 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first90 = new events:SimpleListener();
listener EventListener second90 = new events:SimpleListener();

service /api90 on first90, second90 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first91 = new events:SimpleListener();
listener EventListener second91 = new events:SimpleListener();

service /api91 on first91, second91 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first92 = new events:SimpleListener();
listener EventListener second92 = new events:SimpleListener();

service /api92 on first92, second92 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first93 = new events:SimpleListener();
listener EventListener second93 = new events:SimpleListener();

service /api93 on first93, second93 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first94 = new events:SimpleListener();
listener EventListener second94 = new events:SimpleListener();

service /api94 on first94, second94 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first95 = new events:SimpleListener();
listener EventListener second95 = new events:SimpleListener();

service /api95 on first95, second95 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first96 = new events:SimpleListener();
listener EventListener second96 = new events:SimpleListener();

service /api96 on first96, second96 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first97 = new events:SimpleListener();
listener EventListener second97 = new events:SimpleListener();

service /api97 on first97, second97 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first98 = new events:SimpleListener();
listener EventListener second98 = new events:SimpleListener();

service /api98 on first98, second98 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first99 = new events:SimpleListener();
listener EventListener second99 = new events:SimpleListener();

service /api99 on first99, second99 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first100 = new events:SimpleListener();
listener EventListener second100 = new events:SimpleListener();

service /api100 on first100, second100 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first101 = new events:SimpleListener();
listener EventListener second101 = new events:SimpleListener();

service /api101 on first101, second101 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first102 = new events:SimpleListener();
listener EventListener second102 = new events:SimpleListener();

service /api102 on first102, second102 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first103 = new events:SimpleListener();
listener EventListener second103 = new events:SimpleListener();

service /api103 on first103, second103 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first104 = new events:SimpleListener();
listener EventListener second104 = new events:SimpleListener();

service /api104 on first104, second104 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first105 = new events:SimpleListener();
listener EventListener second105 = new events:SimpleListener();

service /api105 on first105, second105 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first106 = new events:SimpleListener();
listener EventListener second106 = new events:SimpleListener();

service /api106 on first106, second106 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first107 = new events:SimpleListener();
listener EventListener second107 = new events:SimpleListener();

service /api107 on first107, second107 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first108 = new events:SimpleListener();
listener EventListener second108 = new events:SimpleListener();

service /api108 on first108, second108 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first109 = new events:SimpleListener();
listener EventListener second109 = new events:SimpleListener();

service /api109 on first109, second109 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first110 = new events:SimpleListener();
listener EventListener second110 = new events:SimpleListener();

service /api110 on first110, second110 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first111 = new events:SimpleListener();
listener EventListener second111 = new events:SimpleListener();

service /api111 on first111, second111 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first112 = new events:SimpleListener();
listener EventListener second112 = new events:SimpleListener();

service /api112 on first112, second112 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first113 = new events:SimpleListener();
listener EventListener second113 = new events:SimpleListener();

service /api113 on first113, second113 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first114 = new events:SimpleListener();
listener EventListener second114 = new events:SimpleListener();

service /api114 on first114, second114 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first115 = new events:SimpleListener();
listener EventListener second115 = new events:SimpleListener();

service /api115 on first115, second115 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first116 = new events:SimpleListener();
listener EventListener second116 = new events:SimpleListener();

service /api116 on first116, second116 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first117 = new events:SimpleListener();
listener EventListener second117 = new events:SimpleListener();

service /api117 on first117, second117 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first118 = new events:SimpleListener();
listener EventListener second118 = new events:SimpleListener();

service /api118 on first118, second118 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first119 = new events:SimpleListener();
listener EventListener second119 = new events:SimpleListener();

service /api119 on first119, second119 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first120 = new events:SimpleListener();
listener EventListener second120 = new events:SimpleListener();

service /api120 on first120, second120 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first121 = new events:SimpleListener();
listener EventListener second121 = new events:SimpleListener();

service /api121 on first121, second121 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first122 = new events:SimpleListener();
listener EventListener second122 = new events:SimpleListener();

service /api122 on first122, second122 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first123 = new events:SimpleListener();
listener EventListener second123 = new events:SimpleListener();

service /api123 on first123, second123 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first124 = new events:SimpleListener();
listener EventListener second124 = new events:SimpleListener();

service /api124 on first124, second124 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first125 = new events:SimpleListener();
listener EventListener second125 = new events:SimpleListener();

service /api125 on first125, second125 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first126 = new events:SimpleListener();
listener EventListener second126 = new events:SimpleListener();

service /api126 on first126, second126 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first127 = new events:SimpleListener();
listener EventListener second127 = new events:SimpleListener();

service /api127 on first127, second127 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first128 = new events:SimpleListener();
listener EventListener second128 = new events:SimpleListener();

service /api128 on first128, second128 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first129 = new events:SimpleListener();
listener EventListener second129 = new events:SimpleListener();

service /api129 on first129, second129 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first130 = new events:SimpleListener();
listener EventListener second130 = new events:SimpleListener();

service /api130 on first130, second130 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first131 = new events:SimpleListener();
listener EventListener second131 = new events:SimpleListener();

service /api131 on first131, second131 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first132 = new events:SimpleListener();
listener EventListener second132 = new events:SimpleListener();

service /api132 on first132, second132 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first133 = new events:SimpleListener();
listener EventListener second133 = new events:SimpleListener();

service /api133 on first133, second133 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first134 = new events:SimpleListener();
listener EventListener second134 = new events:SimpleListener();

service /api134 on first134, second134 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first135 = new events:SimpleListener();
listener EventListener second135 = new events:SimpleListener();

service /api135 on first135, second135 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first136 = new events:SimpleListener();
listener EventListener second136 = new events:SimpleListener();

service /api136 on first136, second136 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first137 = new events:SimpleListener();
listener EventListener second137 = new events:SimpleListener();

service /api137 on first137, second137 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first138 = new events:SimpleListener();
listener EventListener second138 = new events:SimpleListener();

service /api138 on first138, second138 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first139 = new events:SimpleListener();
listener EventListener second139 = new events:SimpleListener();

service /api139 on first139, second139 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first140 = new events:SimpleListener();
listener EventListener second140 = new events:SimpleListener();

service /api140 on first140, second140 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first141 = new events:SimpleListener();
listener EventListener second141 = new events:SimpleListener();

service /api141 on first141, second141 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first142 = new events:SimpleListener();
listener EventListener second142 = new events:SimpleListener();

service /api142 on first142, second142 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first143 = new events:SimpleListener();
listener EventListener second143 = new events:SimpleListener();

service /api143 on first143, second143 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first144 = new events:SimpleListener();
listener EventListener second144 = new events:SimpleListener();

service /api144 on first144, second144 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first145 = new events:SimpleListener();
listener EventListener second145 = new events:SimpleListener();

service /api145 on first145, second145 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first146 = new events:SimpleListener();
listener EventListener second146 = new events:SimpleListener();

service /api146 on first146, second146 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first147 = new events:SimpleListener();
listener EventListener second147 = new events:SimpleListener();

service /api147 on first147, second147 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first148 = new events:SimpleListener();
listener EventListener second148 = new events:SimpleListener();

service /api148 on first148, second148 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first149 = new events:SimpleListener();
listener EventListener second149 = new events:SimpleListener();

service /api149 on first149, second149 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first150 = new events:SimpleListener();
listener EventListener second150 = new events:SimpleListener();

service /api150 on first150, second150 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first151 = new events:SimpleListener();
listener EventListener second151 = new events:SimpleListener();

service /api151 on first151, second151 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first152 = new events:SimpleListener();
listener EventListener second152 = new events:SimpleListener();

service /api152 on first152, second152 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first153 = new events:SimpleListener();
listener EventListener second153 = new events:SimpleListener();

service /api153 on first153, second153 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first154 = new events:SimpleListener();
listener EventListener second154 = new events:SimpleListener();

service /api154 on first154, second154 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first155 = new events:SimpleListener();
listener EventListener second155 = new events:SimpleListener();

service /api155 on first155, second155 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first156 = new events:SimpleListener();
listener EventListener second156 = new events:SimpleListener();

service /api156 on first156, second156 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first157 = new events:SimpleListener();
listener EventListener second157 = new events:SimpleListener();

service /api157 on first157, second157 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first158 = new events:SimpleListener();
listener EventListener second158 = new events:SimpleListener();

service /api158 on first158, second158 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first159 = new events:SimpleListener();
listener EventListener second159 = new events:SimpleListener();

service /api159 on first159, second159 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first160 = new events:SimpleListener();
listener EventListener second160 = new events:SimpleListener();

service /api160 on first160, second160 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first161 = new events:SimpleListener();
listener EventListener second161 = new events:SimpleListener();

service /api161 on first161, second161 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first162 = new events:SimpleListener();
listener EventListener second162 = new events:SimpleListener();

service /api162 on first162, second162 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first163 = new events:SimpleListener();
listener EventListener second163 = new events:SimpleListener();

service /api163 on first163, second163 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first164 = new events:SimpleListener();
listener EventListener second164 = new events:SimpleListener();

service /api164 on first164, second164 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first165 = new events:SimpleListener();
listener EventListener second165 = new events:SimpleListener();

service /api165 on first165, second165 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first166 = new events:SimpleListener();
listener EventListener second166 = new events:SimpleListener();

service /api166 on first166, second166 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first167 = new events:SimpleListener();
listener EventListener second167 = new events:SimpleListener();

service /api167 on first167, second167 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first168 = new events:SimpleListener();
listener EventListener second168 = new events:SimpleListener();

service /api168 on first168, second168 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first169 = new events:SimpleListener();
listener EventListener second169 = new events:SimpleListener();

service /api169 on first169, second169 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first170 = new events:SimpleListener();
listener EventListener second170 = new events:SimpleListener();

service /api170 on first170, second170 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first171 = new events:SimpleListener();
listener EventListener second171 = new events:SimpleListener();

service /api171 on first171, second171 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first172 = new events:SimpleListener();
listener EventListener second172 = new events:SimpleListener();

service /api172 on first172, second172 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first173 = new events:SimpleListener();
listener EventListener second173 = new events:SimpleListener();

service /api173 on first173, second173 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first174 = new events:SimpleListener();
listener EventListener second174 = new events:SimpleListener();

service /api174 on first174, second174 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first175 = new events:SimpleListener();
listener EventListener second175 = new events:SimpleListener();

service /api175 on first175, second175 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first176 = new events:SimpleListener();
listener EventListener second176 = new events:SimpleListener();

service /api176 on first176, second176 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first177 = new events:SimpleListener();
listener EventListener second177 = new events:SimpleListener();

service /api177 on first177, second177 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first178 = new events:SimpleListener();
listener EventListener second178 = new events:SimpleListener();

service /api178 on first178, second178 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first179 = new events:SimpleListener();
listener EventListener second179 = new events:SimpleListener();

service /api179 on first179, second179 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first180 = new events:SimpleListener();
listener EventListener second180 = new events:SimpleListener();

service /api180 on first180, second180 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first181 = new events:SimpleListener();
listener EventListener second181 = new events:SimpleListener();

service /api181 on first181, second181 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first182 = new events:SimpleListener();
listener EventListener second182 = new events:SimpleListener();

service /api182 on first182, second182 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first183 = new events:SimpleListener();
listener EventListener second183 = new events:SimpleListener();

service /api183 on first183, second183 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first184 = new events:SimpleListener();
listener EventListener second184 = new events:SimpleListener();

service /api184 on first184, second184 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first185 = new events:SimpleListener();
listener EventListener second185 = new events:SimpleListener();

service /api185 on first185, second185 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first186 = new events:SimpleListener();
listener EventListener second186 = new events:SimpleListener();

service /api186 on first186, second186 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first187 = new events:SimpleListener();
listener EventListener second187 = new events:SimpleListener();

service /api187 on first187, second187 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first188 = new events:SimpleListener();
listener EventListener second188 = new events:SimpleListener();

service /api188 on first188, second188 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first189 = new events:SimpleListener();
listener EventListener second189 = new events:SimpleListener();

service /api189 on first189, second189 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first190 = new events:SimpleListener();
listener EventListener second190 = new events:SimpleListener();

service /api190 on first190, second190 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first191 = new events:SimpleListener();
listener EventListener second191 = new events:SimpleListener();

service /api191 on first191, second191 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first192 = new events:SimpleListener();
listener EventListener second192 = new events:SimpleListener();

service /api192 on first192, second192 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first193 = new events:SimpleListener();
listener EventListener second193 = new events:SimpleListener();

service /api193 on first193, second193 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first194 = new events:SimpleListener();
listener EventListener second194 = new events:SimpleListener();

service /api194 on first194, second194 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first195 = new events:SimpleListener();
listener EventListener second195 = new events:SimpleListener();

service /api195 on first195, second195 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first196 = new events:SimpleListener();
listener EventListener second196 = new events:SimpleListener();

service /api196 on first196, second196 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first197 = new events:SimpleListener();
listener EventListener second197 = new events:SimpleListener();

service /api197 on first197, second197 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first198 = new events:SimpleListener();
listener EventListener second198 = new events:SimpleListener();

service /api198 on first198, second198 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first199 = new events:SimpleListener();
listener EventListener second199 = new events:SimpleListener();

service /api199 on first199, second199 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first200 = new events:SimpleListener();
listener EventListener second200 = new events:SimpleListener();

service /api200 on first200, second200 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first201 = new events:SimpleListener();
listener EventListener second201 = new events:SimpleListener();

service /api201 on first201, second201 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first202 = new events:SimpleListener();
listener EventListener second202 = new events:SimpleListener();

service /api202 on first202, second202 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first203 = new events:SimpleListener();
listener EventListener second203 = new events:SimpleListener();

service /api203 on first203, second203 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first204 = new events:SimpleListener();
listener EventListener second204 = new events:SimpleListener();

service /api204 on first204, second204 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first205 = new events:SimpleListener();
listener EventListener second205 = new events:SimpleListener();

service /api205 on first205, second205 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first206 = new events:SimpleListener();
listener EventListener second206 = new events:SimpleListener();

service /api206 on first206, second206 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first207 = new events:SimpleListener();
listener EventListener second207 = new events:SimpleListener();

service /api207 on first207, second207 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first208 = new events:SimpleListener();
listener EventListener second208 = new events:SimpleListener();

service /api208 on first208, second208 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first209 = new events:SimpleListener();
listener EventListener second209 = new events:SimpleListener();

service /api209 on first209, second209 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first210 = new events:SimpleListener();
listener EventListener second210 = new events:SimpleListener();

service /api210 on first210, second210 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first211 = new events:SimpleListener();
listener EventListener second211 = new events:SimpleListener();

service /api211 on first211, second211 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first212 = new events:SimpleListener();
listener EventListener second212 = new events:SimpleListener();

service /api212 on first212, second212 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first213 = new events:SimpleListener();
listener EventListener second213 = new events:SimpleListener();

service /api213 on first213, second213 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first214 = new events:SimpleListener();
listener EventListener second214 = new events:SimpleListener();

service /api214 on first214, second214 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first215 = new events:SimpleListener();
listener EventListener second215 = new events:SimpleListener();

service /api215 on first215, second215 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first216 = new events:SimpleListener();
listener EventListener second216 = new events:SimpleListener();

service /api216 on first216, second216 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first217 = new events:SimpleListener();
listener EventListener second217 = new events:SimpleListener();

service /api217 on first217, second217 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first218 = new events:SimpleListener();
listener EventListener second218 = new events:SimpleListener();

service /api218 on first218, second218 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first219 = new events:SimpleListener();
listener EventListener second219 = new events:SimpleListener();

service /api219 on first219, second219 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first220 = new events:SimpleListener();
listener EventListener second220 = new events:SimpleListener();

service /api220 on first220, second220 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first221 = new events:SimpleListener();
listener EventListener second221 = new events:SimpleListener();

service /api221 on first221, second221 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first222 = new events:SimpleListener();
listener EventListener second222 = new events:SimpleListener();

service /api222 on first222, second222 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first223 = new events:SimpleListener();
listener EventListener second223 = new events:SimpleListener();

service /api223 on first223, second223 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first224 = new events:SimpleListener();
listener EventListener second224 = new events:SimpleListener();

service /api224 on first224, second224 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first225 = new events:SimpleListener();
listener EventListener second225 = new events:SimpleListener();

service /api225 on first225, second225 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first226 = new events:SimpleListener();
listener EventListener second226 = new events:SimpleListener();

service /api226 on first226, second226 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first227 = new events:SimpleListener();
listener EventListener second227 = new events:SimpleListener();

service /api227 on first227, second227 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first228 = new events:SimpleListener();
listener EventListener second228 = new events:SimpleListener();

service /api228 on first228, second228 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first229 = new events:SimpleListener();
listener EventListener second229 = new events:SimpleListener();

service /api229 on first229, second229 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first230 = new events:SimpleListener();
listener EventListener second230 = new events:SimpleListener();

service /api230 on first230, second230 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first231 = new events:SimpleListener();
listener EventListener second231 = new events:SimpleListener();

service /api231 on first231, second231 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first232 = new events:SimpleListener();
listener EventListener second232 = new events:SimpleListener();

service /api232 on first232, second232 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first233 = new events:SimpleListener();
listener EventListener second233 = new events:SimpleListener();

service /api233 on first233, second233 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first234 = new events:SimpleListener();
listener EventListener second234 = new events:SimpleListener();

service /api234 on first234, second234 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first235 = new events:SimpleListener();
listener EventListener second235 = new events:SimpleListener();

service /api235 on first235, second235 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first236 = new events:SimpleListener();
listener EventListener second236 = new events:SimpleListener();

service /api236 on first236, second236 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first237 = new events:SimpleListener();
listener EventListener second237 = new events:SimpleListener();

service /api237 on first237, second237 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first238 = new events:SimpleListener();
listener EventListener second238 = new events:SimpleListener();

service /api238 on first238, second238 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first239 = new events:SimpleListener();
listener EventListener second239 = new events:SimpleListener();

service /api239 on first239, second239 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first240 = new events:SimpleListener();
listener EventListener second240 = new events:SimpleListener();

service /api240 on first240, second240 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first241 = new events:SimpleListener();
listener EventListener second241 = new events:SimpleListener();

service /api241 on first241, second241 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first242 = new events:SimpleListener();
listener EventListener second242 = new events:SimpleListener();

service /api242 on first242, second242 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first243 = new events:SimpleListener();
listener EventListener second243 = new events:SimpleListener();

service /api243 on first243, second243 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first244 = new events:SimpleListener();
listener EventListener second244 = new events:SimpleListener();

service /api244 on first244, second244 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first245 = new events:SimpleListener();
listener EventListener second245 = new events:SimpleListener();

service /api245 on first245, second245 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first246 = new events:SimpleListener();
listener EventListener second246 = new events:SimpleListener();

service /api246 on first246, second246 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first247 = new events:SimpleListener();
listener EventListener second247 = new events:SimpleListener();

service /api247 on first247, second247 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first248 = new events:SimpleListener();
listener EventListener second248 = new events:SimpleListener();

service /api248 on first248, second248 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first249 = new events:SimpleListener();
listener EventListener second249 = new events:SimpleListener();

service /api249 on first249, second249 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first250 = new events:SimpleListener();
listener EventListener second250 = new events:SimpleListener();

service /api250 on first250, second250 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first251 = new events:SimpleListener();
listener EventListener second251 = new events:SimpleListener();

service /api251 on first251, second251 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first252 = new events:SimpleListener();
listener EventListener second252 = new events:SimpleListener();

service /api252 on first252, second252 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first253 = new events:SimpleListener();
listener EventListener second253 = new events:SimpleListener();

service /api253 on first253, second253 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first254 = new events:SimpleListener();
listener EventListener second254 = new events:SimpleListener();

service /api254 on first254, second254 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first255 = new events:SimpleListener();
listener EventListener second255 = new events:SimpleListener();

service /api255 on first255, second255 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first256 = new events:SimpleListener();
listener EventListener second256 = new events:SimpleListener();

service /api256 on first256, second256 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first257 = new events:SimpleListener();
listener EventListener second257 = new events:SimpleListener();

service /api257 on first257, second257 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first258 = new events:SimpleListener();
listener EventListener second258 = new events:SimpleListener();

service /api258 on first258, second258 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first259 = new events:SimpleListener();
listener EventListener second259 = new events:SimpleListener();

service /api259 on first259, second259 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first260 = new events:SimpleListener();
listener EventListener second260 = new events:SimpleListener();

service /api260 on first260, second260 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first261 = new events:SimpleListener();
listener EventListener second261 = new events:SimpleListener();

service /api261 on first261, second261 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first262 = new events:SimpleListener();
listener EventListener second262 = new events:SimpleListener();

service /api262 on first262, second262 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first263 = new events:SimpleListener();
listener EventListener second263 = new events:SimpleListener();

service /api263 on first263, second263 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first264 = new events:SimpleListener();
listener EventListener second264 = new events:SimpleListener();

service /api264 on first264, second264 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first265 = new events:SimpleListener();
listener EventListener second265 = new events:SimpleListener();

service /api265 on first265, second265 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first266 = new events:SimpleListener();
listener EventListener second266 = new events:SimpleListener();

service /api266 on first266, second266 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first267 = new events:SimpleListener();
listener EventListener second267 = new events:SimpleListener();

service /api267 on first267, second267 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first268 = new events:SimpleListener();
listener EventListener second268 = new events:SimpleListener();

service /api268 on first268, second268 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first269 = new events:SimpleListener();
listener EventListener second269 = new events:SimpleListener();

service /api269 on first269, second269 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first270 = new events:SimpleListener();
listener EventListener second270 = new events:SimpleListener();

service /api270 on first270, second270 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first271 = new events:SimpleListener();
listener EventListener second271 = new events:SimpleListener();

service /api271 on first271, second271 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first272 = new events:SimpleListener();
listener EventListener second272 = new events:SimpleListener();

service /api272 on first272, second272 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first273 = new events:SimpleListener();
listener EventListener second273 = new events:SimpleListener();

service /api273 on first273, second273 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first274 = new events:SimpleListener();
listener EventListener second274 = new events:SimpleListener();

service /api274 on first274, second274 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first275 = new events:SimpleListener();
listener EventListener second275 = new events:SimpleListener();

service /api275 on first275, second275 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first276 = new events:SimpleListener();
listener EventListener second276 = new events:SimpleListener();

service /api276 on first276, second276 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first277 = new events:SimpleListener();
listener EventListener second277 = new events:SimpleListener();

service /api277 on first277, second277 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first278 = new events:SimpleListener();
listener EventListener second278 = new events:SimpleListener();

service /api278 on first278, second278 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first279 = new events:SimpleListener();
listener EventListener second279 = new events:SimpleListener();

service /api279 on first279, second279 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first280 = new events:SimpleListener();
listener EventListener second280 = new events:SimpleListener();

service /api280 on first280, second280 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first281 = new events:SimpleListener();
listener EventListener second281 = new events:SimpleListener();

service /api281 on first281, second281 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first282 = new events:SimpleListener();
listener EventListener second282 = new events:SimpleListener();

service /api282 on first282, second282 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first283 = new events:SimpleListener();
listener EventListener second283 = new events:SimpleListener();

service /api283 on first283, second283 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first284 = new events:SimpleListener();
listener EventListener second284 = new events:SimpleListener();

service /api284 on first284, second284 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first285 = new events:SimpleListener();
listener EventListener second285 = new events:SimpleListener();

service /api285 on first285, second285 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first286 = new events:SimpleListener();
listener EventListener second286 = new events:SimpleListener();

service /api286 on first286, second286 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first287 = new events:SimpleListener();
listener EventListener second287 = new events:SimpleListener();

service /api287 on first287, second287 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first288 = new events:SimpleListener();
listener EventListener second288 = new events:SimpleListener();

service /api288 on first288, second288 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first289 = new events:SimpleListener();
listener EventListener second289 = new events:SimpleListener();

service /api289 on first289, second289 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first290 = new events:SimpleListener();
listener EventListener second290 = new events:SimpleListener();

service /api290 on first290, second290 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first291 = new events:SimpleListener();
listener EventListener second291 = new events:SimpleListener();

service /api291 on first291, second291 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first292 = new events:SimpleListener();
listener EventListener second292 = new events:SimpleListener();

service /api292 on first292, second292 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first293 = new events:SimpleListener();
listener EventListener second293 = new events:SimpleListener();

service /api293 on first293, second293 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first294 = new events:SimpleListener();
listener EventListener second294 = new events:SimpleListener();

service /api294 on first294, second294 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first295 = new events:SimpleListener();
listener EventListener second295 = new events:SimpleListener();

service /api295 on first295, second295 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first296 = new events:SimpleListener();
listener EventListener second296 = new events:SimpleListener();

service /api296 on first296, second296 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first297 = new events:SimpleListener();
listener EventListener second297 = new events:SimpleListener();

service /api297 on first297, second297 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first298 = new events:SimpleListener();
listener EventListener second298 = new events:SimpleListener();

service /api298 on first298, second298 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first299 = new events:SimpleListener();
listener EventListener second299 = new events:SimpleListener();

service /api299 on first299, second299 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first300 = new events:SimpleListener();
listener EventListener second300 = new events:SimpleListener();

service /api300 on first300, second300 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first301 = new events:SimpleListener();
listener EventListener second301 = new events:SimpleListener();

service /api301 on first301, second301 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first302 = new events:SimpleListener();
listener EventListener second302 = new events:SimpleListener();

service /api302 on first302, second302 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first303 = new events:SimpleListener();
listener EventListener second303 = new events:SimpleListener();

service /api303 on first303, second303 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first304 = new events:SimpleListener();
listener EventListener second304 = new events:SimpleListener();

service /api304 on first304, second304 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first305 = new events:SimpleListener();
listener EventListener second305 = new events:SimpleListener();

service /api305 on first305, second305 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first306 = new events:SimpleListener();
listener EventListener second306 = new events:SimpleListener();

service /api306 on first306, second306 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first307 = new events:SimpleListener();
listener EventListener second307 = new events:SimpleListener();

service /api307 on first307, second307 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first308 = new events:SimpleListener();
listener EventListener second308 = new events:SimpleListener();

service /api308 on first308, second308 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first309 = new events:SimpleListener();
listener EventListener second309 = new events:SimpleListener();

service /api309 on first309, second309 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first310 = new events:SimpleListener();
listener EventListener second310 = new events:SimpleListener();

service /api310 on first310, second310 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first311 = new events:SimpleListener();
listener EventListener second311 = new events:SimpleListener();

service /api311 on first311, second311 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first312 = new events:SimpleListener();
listener EventListener second312 = new events:SimpleListener();

service /api312 on first312, second312 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first313 = new events:SimpleListener();
listener EventListener second313 = new events:SimpleListener();

service /api313 on first313, second313 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first314 = new events:SimpleListener();
listener EventListener second314 = new events:SimpleListener();

service /api314 on first314, second314 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first315 = new events:SimpleListener();
listener EventListener second315 = new events:SimpleListener();

service /api315 on first315, second315 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first316 = new events:SimpleListener();
listener EventListener second316 = new events:SimpleListener();

service /api316 on first316, second316 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first317 = new events:SimpleListener();
listener EventListener second317 = new events:SimpleListener();

service /api317 on first317, second317 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first318 = new events:SimpleListener();
listener EventListener second318 = new events:SimpleListener();

service /api318 on first318, second318 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first319 = new events:SimpleListener();
listener EventListener second319 = new events:SimpleListener();

service /api319 on first319, second319 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first320 = new events:SimpleListener();
listener EventListener second320 = new events:SimpleListener();

service /api320 on first320, second320 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first321 = new events:SimpleListener();
listener EventListener second321 = new events:SimpleListener();

service /api321 on first321, second321 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first322 = new events:SimpleListener();
listener EventListener second322 = new events:SimpleListener();

service /api322 on first322, second322 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first323 = new events:SimpleListener();
listener EventListener second323 = new events:SimpleListener();

service /api323 on first323, second323 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first324 = new events:SimpleListener();
listener EventListener second324 = new events:SimpleListener();

service /api324 on first324, second324 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first325 = new events:SimpleListener();
listener EventListener second325 = new events:SimpleListener();

service /api325 on first325, second325 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first326 = new events:SimpleListener();
listener EventListener second326 = new events:SimpleListener();

service /api326 on first326, second326 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first327 = new events:SimpleListener();
listener EventListener second327 = new events:SimpleListener();

service /api327 on first327, second327 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first328 = new events:SimpleListener();
listener EventListener second328 = new events:SimpleListener();

service /api328 on first328, second328 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first329 = new events:SimpleListener();
listener EventListener second329 = new events:SimpleListener();

service /api329 on first329, second329 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first330 = new events:SimpleListener();
listener EventListener second330 = new events:SimpleListener();

service /api330 on first330, second330 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first331 = new events:SimpleListener();
listener EventListener second331 = new events:SimpleListener();

service /api331 on first331, second331 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first332 = new events:SimpleListener();
listener EventListener second332 = new events:SimpleListener();

service /api332 on first332, second332 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first333 = new events:SimpleListener();
listener EventListener second333 = new events:SimpleListener();

service /api333 on first333, second333 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first334 = new events:SimpleListener();
listener EventListener second334 = new events:SimpleListener();

service /api334 on first334, second334 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first335 = new events:SimpleListener();
listener EventListener second335 = new events:SimpleListener();

service /api335 on first335, second335 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first336 = new events:SimpleListener();
listener EventListener second336 = new events:SimpleListener();

service /api336 on first336, second336 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first337 = new events:SimpleListener();
listener EventListener second337 = new events:SimpleListener();

service /api337 on first337, second337 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first338 = new events:SimpleListener();
listener EventListener second338 = new events:SimpleListener();

service /api338 on first338, second338 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first339 = new events:SimpleListener();
listener EventListener second339 = new events:SimpleListener();

service /api339 on first339, second339 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first340 = new events:SimpleListener();
listener EventListener second340 = new events:SimpleListener();

service /api340 on first340, second340 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first341 = new events:SimpleListener();
listener EventListener second341 = new events:SimpleListener();

service /api341 on first341, second341 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first342 = new events:SimpleListener();
listener EventListener second342 = new events:SimpleListener();

service /api342 on first342, second342 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first343 = new events:SimpleListener();
listener EventListener second343 = new events:SimpleListener();

service /api343 on first343, second343 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first344 = new events:SimpleListener();
listener EventListener second344 = new events:SimpleListener();

service /api344 on first344, second344 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first345 = new events:SimpleListener();
listener EventListener second345 = new events:SimpleListener();

service /api345 on first345, second345 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first346 = new events:SimpleListener();
listener EventListener second346 = new events:SimpleListener();

service /api346 on first346, second346 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first347 = new events:SimpleListener();
listener EventListener second347 = new events:SimpleListener();

service /api347 on first347, second347 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first348 = new events:SimpleListener();
listener EventListener second348 = new events:SimpleListener();

service /api348 on first348, second348 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first349 = new events:SimpleListener();
listener EventListener second349 = new events:SimpleListener();

service /api349 on first349, second349 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first350 = new events:SimpleListener();
listener EventListener second350 = new events:SimpleListener();

service /api350 on first350, second350 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first351 = new events:SimpleListener();
listener EventListener second351 = new events:SimpleListener();

service /api351 on first351, second351 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first352 = new events:SimpleListener();
listener EventListener second352 = new events:SimpleListener();

service /api352 on first352, second352 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first353 = new events:SimpleListener();
listener EventListener second353 = new events:SimpleListener();

service /api353 on first353, second353 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first354 = new events:SimpleListener();
listener EventListener second354 = new events:SimpleListener();

service /api354 on first354, second354 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first355 = new events:SimpleListener();
listener EventListener second355 = new events:SimpleListener();

service /api355 on first355, second355 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first356 = new events:SimpleListener();
listener EventListener second356 = new events:SimpleListener();

service /api356 on first356, second356 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first357 = new events:SimpleListener();
listener EventListener second357 = new events:SimpleListener();

service /api357 on first357, second357 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first358 = new events:SimpleListener();
listener EventListener second358 = new events:SimpleListener();

service /api358 on first358, second358 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first359 = new events:SimpleListener();
listener EventListener second359 = new events:SimpleListener();

service /api359 on first359, second359 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first360 = new events:SimpleListener();
listener EventListener second360 = new events:SimpleListener();

service /api360 on first360, second360 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first361 = new events:SimpleListener();
listener EventListener second361 = new events:SimpleListener();

service /api361 on first361, second361 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first362 = new events:SimpleListener();
listener EventListener second362 = new events:SimpleListener();

service /api362 on first362, second362 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first363 = new events:SimpleListener();
listener EventListener second363 = new events:SimpleListener();

service /api363 on first363, second363 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first364 = new events:SimpleListener();
listener EventListener second364 = new events:SimpleListener();

service /api364 on first364, second364 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first365 = new events:SimpleListener();
listener EventListener second365 = new events:SimpleListener();

service /api365 on first365, second365 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first366 = new events:SimpleListener();
listener EventListener second366 = new events:SimpleListener();

service /api366 on first366, second366 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first367 = new events:SimpleListener();
listener EventListener second367 = new events:SimpleListener();

service /api367 on first367, second367 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first368 = new events:SimpleListener();
listener EventListener second368 = new events:SimpleListener();

service /api368 on first368, second368 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first369 = new events:SimpleListener();
listener EventListener second369 = new events:SimpleListener();

service /api369 on first369, second369 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first370 = new events:SimpleListener();
listener EventListener second370 = new events:SimpleListener();

service /api370 on first370, second370 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first371 = new events:SimpleListener();
listener EventListener second371 = new events:SimpleListener();

service /api371 on first371, second371 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first372 = new events:SimpleListener();
listener EventListener second372 = new events:SimpleListener();

service /api372 on first372, second372 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first373 = new events:SimpleListener();
listener EventListener second373 = new events:SimpleListener();

service /api373 on first373, second373 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first374 = new events:SimpleListener();
listener EventListener second374 = new events:SimpleListener();

service /api374 on first374, second374 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first375 = new events:SimpleListener();
listener EventListener second375 = new events:SimpleListener();

service /api375 on first375, second375 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first376 = new events:SimpleListener();
listener EventListener second376 = new events:SimpleListener();

service /api376 on first376, second376 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first377 = new events:SimpleListener();
listener EventListener second377 = new events:SimpleListener();

service /api377 on first377, second377 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first378 = new events:SimpleListener();
listener EventListener second378 = new events:SimpleListener();

service /api378 on first378, second378 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first379 = new events:SimpleListener();
listener EventListener second379 = new events:SimpleListener();

service /api379 on first379, second379 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first380 = new events:SimpleListener();
listener EventListener second380 = new events:SimpleListener();

service /api380 on first380, second380 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first381 = new events:SimpleListener();
listener EventListener second381 = new events:SimpleListener();

service /api381 on first381, second381 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first382 = new events:SimpleListener();
listener EventListener second382 = new events:SimpleListener();

service /api382 on first382, second382 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first383 = new events:SimpleListener();
listener EventListener second383 = new events:SimpleListener();

service /api383 on first383, second383 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first384 = new events:SimpleListener();
listener EventListener second384 = new events:SimpleListener();

service /api384 on first384, second384 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first385 = new events:SimpleListener();
listener EventListener second385 = new events:SimpleListener();

service /api385 on first385, second385 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first386 = new events:SimpleListener();
listener EventListener second386 = new events:SimpleListener();

service /api386 on first386, second386 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first387 = new events:SimpleListener();
listener EventListener second387 = new events:SimpleListener();

service /api387 on first387, second387 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first388 = new events:SimpleListener();
listener EventListener second388 = new events:SimpleListener();

service /api388 on first388, second388 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first389 = new events:SimpleListener();
listener EventListener second389 = new events:SimpleListener();

service /api389 on first389, second389 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first390 = new events:SimpleListener();
listener EventListener second390 = new events:SimpleListener();

service /api390 on first390, second390 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first391 = new events:SimpleListener();
listener EventListener second391 = new events:SimpleListener();

service /api391 on first391, second391 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first392 = new events:SimpleListener();
listener EventListener second392 = new events:SimpleListener();

service /api392 on first392, second392 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first393 = new events:SimpleListener();
listener EventListener second393 = new events:SimpleListener();

service /api393 on first393, second393 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first394 = new events:SimpleListener();
listener EventListener second394 = new events:SimpleListener();

service /api394 on first394, second394 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first395 = new events:SimpleListener();
listener EventListener second395 = new events:SimpleListener();

service /api395 on first395, second395 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first396 = new events:SimpleListener();
listener EventListener second396 = new events:SimpleListener();

service /api396 on first396, second396 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first397 = new events:SimpleListener();
listener EventListener second397 = new events:SimpleListener();

service /api397 on first397, second397 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first398 = new events:SimpleListener();
listener EventListener second398 = new events:SimpleListener();

service /api398 on first398, second398 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first399 = new events:SimpleListener();
listener EventListener second399 = new events:SimpleListener();

service /api399 on first399, second399 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first400 = new events:SimpleListener();
listener EventListener second400 = new events:SimpleListener();

service /api400 on first400, second400 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first401 = new events:SimpleListener();
listener EventListener second401 = new events:SimpleListener();

service /api401 on first401, second401 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first402 = new events:SimpleListener();
listener EventListener second402 = new events:SimpleListener();

service /api402 on first402, second402 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first403 = new events:SimpleListener();
listener EventListener second403 = new events:SimpleListener();

service /api403 on first403, second403 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first404 = new events:SimpleListener();
listener EventListener second404 = new events:SimpleListener();

service /api404 on first404, second404 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first405 = new events:SimpleListener();
listener EventListener second405 = new events:SimpleListener();

service /api405 on first405, second405 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first406 = new events:SimpleListener();
listener EventListener second406 = new events:SimpleListener();

service /api406 on first406, second406 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first407 = new events:SimpleListener();
listener EventListener second407 = new events:SimpleListener();

service /api407 on first407, second407 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first408 = new events:SimpleListener();
listener EventListener second408 = new events:SimpleListener();

service /api408 on first408, second408 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first409 = new events:SimpleListener();
listener EventListener second409 = new events:SimpleListener();

service /api409 on first409, second409 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first410 = new events:SimpleListener();
listener EventListener second410 = new events:SimpleListener();

service /api410 on first410, second410 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first411 = new events:SimpleListener();
listener EventListener second411 = new events:SimpleListener();

service /api411 on first411, second411 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first412 = new events:SimpleListener();
listener EventListener second412 = new events:SimpleListener();

service /api412 on first412, second412 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first413 = new events:SimpleListener();
listener EventListener second413 = new events:SimpleListener();

service /api413 on first413, second413 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first414 = new events:SimpleListener();
listener EventListener second414 = new events:SimpleListener();

service /api414 on first414, second414 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first415 = new events:SimpleListener();
listener EventListener second415 = new events:SimpleListener();

service /api415 on first415, second415 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first416 = new events:SimpleListener();
listener EventListener second416 = new events:SimpleListener();

service /api416 on first416, second416 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first417 = new events:SimpleListener();
listener EventListener second417 = new events:SimpleListener();

service /api417 on first417, second417 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first418 = new events:SimpleListener();
listener EventListener second418 = new events:SimpleListener();

service /api418 on first418, second418 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first419 = new events:SimpleListener();
listener EventListener second419 = new events:SimpleListener();

service /api419 on first419, second419 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first420 = new events:SimpleListener();
listener EventListener second420 = new events:SimpleListener();

service /api420 on first420, second420 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first421 = new events:SimpleListener();
listener EventListener second421 = new events:SimpleListener();

service /api421 on first421, second421 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first422 = new events:SimpleListener();
listener EventListener second422 = new events:SimpleListener();

service /api422 on first422, second422 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first423 = new events:SimpleListener();
listener EventListener second423 = new events:SimpleListener();

service /api423 on first423, second423 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first424 = new events:SimpleListener();
listener EventListener second424 = new events:SimpleListener();

service /api424 on first424, second424 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first425 = new events:SimpleListener();
listener EventListener second425 = new events:SimpleListener();

service /api425 on first425, second425 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first426 = new events:SimpleListener();
listener EventListener second426 = new events:SimpleListener();

service /api426 on first426, second426 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first427 = new events:SimpleListener();
listener EventListener second427 = new events:SimpleListener();

service /api427 on first427, second427 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first428 = new events:SimpleListener();
listener EventListener second428 = new events:SimpleListener();

service /api428 on first428, second428 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first429 = new events:SimpleListener();
listener EventListener second429 = new events:SimpleListener();

service /api429 on first429, second429 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first430 = new events:SimpleListener();
listener EventListener second430 = new events:SimpleListener();

service /api430 on first430, second430 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first431 = new events:SimpleListener();
listener EventListener second431 = new events:SimpleListener();

service /api431 on first431, second431 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first432 = new events:SimpleListener();
listener EventListener second432 = new events:SimpleListener();

service /api432 on first432, second432 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first433 = new events:SimpleListener();
listener EventListener second433 = new events:SimpleListener();

service /api433 on first433, second433 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first434 = new events:SimpleListener();
listener EventListener second434 = new events:SimpleListener();

service /api434 on first434, second434 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first435 = new events:SimpleListener();
listener EventListener second435 = new events:SimpleListener();

service /api435 on first435, second435 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first436 = new events:SimpleListener();
listener EventListener second436 = new events:SimpleListener();

service /api436 on first436, second436 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first437 = new events:SimpleListener();
listener EventListener second437 = new events:SimpleListener();

service /api437 on first437, second437 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first438 = new events:SimpleListener();
listener EventListener second438 = new events:SimpleListener();

service /api438 on first438, second438 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first439 = new events:SimpleListener();
listener EventListener second439 = new events:SimpleListener();

service /api439 on first439, second439 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first440 = new events:SimpleListener();
listener EventListener second440 = new events:SimpleListener();

service /api440 on first440, second440 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first441 = new events:SimpleListener();
listener EventListener second441 = new events:SimpleListener();

service /api441 on first441, second441 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first442 = new events:SimpleListener();
listener EventListener second442 = new events:SimpleListener();

service /api442 on first442, second442 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first443 = new events:SimpleListener();
listener EventListener second443 = new events:SimpleListener();

service /api443 on first443, second443 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first444 = new events:SimpleListener();
listener EventListener second444 = new events:SimpleListener();

service /api444 on first444, second444 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first445 = new events:SimpleListener();
listener EventListener second445 = new events:SimpleListener();

service /api445 on first445, second445 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first446 = new events:SimpleListener();
listener EventListener second446 = new events:SimpleListener();

service /api446 on first446, second446 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first447 = new events:SimpleListener();
listener EventListener second447 = new events:SimpleListener();

service /api447 on first447, second447 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first448 = new events:SimpleListener();
listener EventListener second448 = new events:SimpleListener();

service /api448 on first448, second448 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first449 = new events:SimpleListener();
listener EventListener second449 = new events:SimpleListener();

service /api449 on first449, second449 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first450 = new events:SimpleListener();
listener EventListener second450 = new events:SimpleListener();

service /api450 on first450, second450 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first451 = new events:SimpleListener();
listener EventListener second451 = new events:SimpleListener();

service /api451 on first451, second451 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first452 = new events:SimpleListener();
listener EventListener second452 = new events:SimpleListener();

service /api452 on first452, second452 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first453 = new events:SimpleListener();
listener EventListener second453 = new events:SimpleListener();

service /api453 on first453, second453 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first454 = new events:SimpleListener();
listener EventListener second454 = new events:SimpleListener();

service /api454 on first454, second454 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first455 = new events:SimpleListener();
listener EventListener second455 = new events:SimpleListener();

service /api455 on first455, second455 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first456 = new events:SimpleListener();
listener EventListener second456 = new events:SimpleListener();

service /api456 on first456, second456 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first457 = new events:SimpleListener();
listener EventListener second457 = new events:SimpleListener();

service /api457 on first457, second457 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first458 = new events:SimpleListener();
listener EventListener second458 = new events:SimpleListener();

service /api458 on first458, second458 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first459 = new events:SimpleListener();
listener EventListener second459 = new events:SimpleListener();

service /api459 on first459, second459 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first460 = new events:SimpleListener();
listener EventListener second460 = new events:SimpleListener();

service /api460 on first460, second460 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first461 = new events:SimpleListener();
listener EventListener second461 = new events:SimpleListener();

service /api461 on first461, second461 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first462 = new events:SimpleListener();
listener EventListener second462 = new events:SimpleListener();

service /api462 on first462, second462 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first463 = new events:SimpleListener();
listener EventListener second463 = new events:SimpleListener();

service /api463 on first463, second463 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first464 = new events:SimpleListener();
listener EventListener second464 = new events:SimpleListener();

service /api464 on first464, second464 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first465 = new events:SimpleListener();
listener EventListener second465 = new events:SimpleListener();

service /api465 on first465, second465 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first466 = new events:SimpleListener();
listener EventListener second466 = new events:SimpleListener();

service /api466 on first466, second466 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first467 = new events:SimpleListener();
listener EventListener second467 = new events:SimpleListener();

service /api467 on first467, second467 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first468 = new events:SimpleListener();
listener EventListener second468 = new events:SimpleListener();

service /api468 on first468, second468 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first469 = new events:SimpleListener();
listener EventListener second469 = new events:SimpleListener();

service /api469 on first469, second469 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first470 = new events:SimpleListener();
listener EventListener second470 = new events:SimpleListener();

service /api470 on first470, second470 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first471 = new events:SimpleListener();
listener EventListener second471 = new events:SimpleListener();

service /api471 on first471, second471 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first472 = new events:SimpleListener();
listener EventListener second472 = new events:SimpleListener();

service /api472 on first472, second472 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first473 = new events:SimpleListener();
listener EventListener second473 = new events:SimpleListener();

service /api473 on first473, second473 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first474 = new events:SimpleListener();
listener EventListener second474 = new events:SimpleListener();

service /api474 on first474, second474 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first475 = new events:SimpleListener();
listener EventListener second475 = new events:SimpleListener();

service /api475 on first475, second475 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first476 = new events:SimpleListener();
listener EventListener second476 = new events:SimpleListener();

service /api476 on first476, second476 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first477 = new events:SimpleListener();
listener EventListener second477 = new events:SimpleListener();

service /api477 on first477, second477 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first478 = new events:SimpleListener();
listener EventListener second478 = new events:SimpleListener();

service /api478 on first478, second478 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first479 = new events:SimpleListener();
listener EventListener second479 = new events:SimpleListener();

service /api479 on first479, second479 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first480 = new events:SimpleListener();
listener EventListener second480 = new events:SimpleListener();

service /api480 on first480, second480 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first481 = new events:SimpleListener();
listener EventListener second481 = new events:SimpleListener();

service /api481 on first481, second481 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first482 = new events:SimpleListener();
listener EventListener second482 = new events:SimpleListener();

service /api482 on first482, second482 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first483 = new events:SimpleListener();
listener EventListener second483 = new events:SimpleListener();

service /api483 on first483, second483 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first484 = new events:SimpleListener();
listener EventListener second484 = new events:SimpleListener();

service /api484 on first484, second484 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first485 = new events:SimpleListener();
listener EventListener second485 = new events:SimpleListener();

service /api485 on first485, second485 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first486 = new events:SimpleListener();
listener EventListener second486 = new events:SimpleListener();

service /api486 on first486, second486 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first487 = new events:SimpleListener();
listener EventListener second487 = new events:SimpleListener();

service /api487 on first487, second487 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first488 = new events:SimpleListener();
listener EventListener second488 = new events:SimpleListener();

service /api488 on first488, second488 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first489 = new events:SimpleListener();
listener EventListener second489 = new events:SimpleListener();

service /api489 on first489, second489 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first490 = new events:SimpleListener();
listener EventListener second490 = new events:SimpleListener();

service /api490 on first490, second490 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first491 = new events:SimpleListener();
listener EventListener second491 = new events:SimpleListener();

service /api491 on first491, second491 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first492 = new events:SimpleListener();
listener EventListener second492 = new events:SimpleListener();

service /api492 on first492, second492 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first493 = new events:SimpleListener();
listener EventListener second493 = new events:SimpleListener();

service /api493 on first493, second493 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first494 = new events:SimpleListener();
listener EventListener second494 = new events:SimpleListener();

service /api494 on first494, second494 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first495 = new events:SimpleListener();
listener EventListener second495 = new events:SimpleListener();

service /api495 on first495, second495 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first496 = new events:SimpleListener();
listener EventListener second496 = new events:SimpleListener();

service /api496 on first496, second496 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first497 = new events:SimpleListener();
listener EventListener second497 = new events:SimpleListener();

service /api497 on first497, second497 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first498 = new events:SimpleListener();
listener EventListener second498 = new events:SimpleListener();

service /api498 on first498, second498 {
    resource function get users/[int id]() returns string => id.toString();
}

listener EventListener first499 = new events:SimpleListener();
listener EventListener second499 = new events:SimpleListener();

service /api499 on first499, second499 {
    resource function get users/[int id]() returns string => id.toString();
}

public function main() {
    io:println("done"); // @output done
    panic error("stop listeners"); // @panic
}
