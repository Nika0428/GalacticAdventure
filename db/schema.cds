using { cuid, managed, sap.common.CodeList } from '@sap/cds/common';

namespace sap.capire.space;

entity Spacefarers : cuid, managed {
    name                     : String @title: 'Name';
    species                  : String @title: 'Species';
    homeworld                : String @title: 'Homeworld';
    originPlanet             : String @title: 'Origin Planet';
    stardustCollection       : Integer @title: 'Stardust Collection';
    wormholeNavigationSkill  : Integer @title: 'Wormhole Navigation Skill';

    spacesuitColor           : Association to SpacesuitColors;
    allegiance               : Association to Allegiances;
    lightsaberColor          : Association to LightsaberColors;
    forceAffinity            : Association to ForceAffinities;
    rank                     : Association to Ranks;

    armorType                : String;
    droidCompanion           : String;
    lineage                  : String;
    midiChlorianCount        : Integer @title: 'Force Strength';
    forcePowerSpecialty      : Association to ForcePowers;
    starfighterKills         : Association to StarfighterKills;
    darkSideTemptationLevel  : Association to DarkSideTemptation;
    diplomacyRating          : Association to DiplomacyRating;

    department               : Association to Departments;
    position                 : Association to Positions;

    missions                 : Composition of many Missions on missions.spacefarer = $self;
}

entity Missions : cuid, managed {
    spacefarer  : Association to Spacefarers;
    title       : String;
    location    : String;
    outcome     : String;
    date        : DateTime;
}

// --- CodeLists ---
entity ForceAffinities : CodeList {
    key code : String enum { 
        LS = 'LS';
        DS = 'DS';
        NE = 'NE';
    };
}

entity Allegiances : CodeList {
    key code : String enum { 
        JO = 'JO';
        SE = 'SE';
        RA = 'RA';
        GE = 'GE';
        MA = 'MA';
        BH = 'BH';
        NE = 'NE';
    };
}

entity LightsaberColors : CodeList {
    key code : String enum { 
        BL = 'BL';
        GR = 'GR';
        RD = 'RD';
        PU = 'PU';
        YL = 'YL';
        WH = 'WH';
    };
}

entity Ranks : CodeList {
    key code : String enum { 
        AP = 'AP';
        KN = 'KN';
        MS = 'MS';
        SR = 'SR';
        CM = 'CM';
        BH = 'BH';
    };
}

entity ForcePowers : CodeList {
    key code : String enum { 
        TK = 'TK';
        MT = 'MT';
        FL = 'FL';
        FP = 'FP';
        HL = 'HL';
    };
}

entity StarfighterKills : CodeList {
    key code : String enum { 
        SK0 = 'SK0';
        SK1 = 'SK1';
        SK2 = 'SK2';
        SK3 = 'SK3';
        SK4 = 'SK4';
        SK5 = 'SK5';
    };
}

entity DarkSideTemptation : CodeList {
    key code : String enum { 
        DS0 = 'DS0';
        DS1 = 'DS1';
        DS2 = 'DS2';
        DS3 = 'DS3';
        DS4 = 'DS4';
    };
}

entity DiplomacyRating : CodeList {
    key code : String enum { 
        DR1 = 'DR1';
        DR2 = 'DR2';
        DR3 = 'DR3';
        DR4 = 'DR4';
    };
}

entity SpacesuitColors : CodeList {
    key code : String enum { 
        R  = 'R';
        B  = 'B';
        G  = 'G';
        S  = 'S';
        Gd = 'Gd';
        Bk = 'Bk';
    };
}

entity Departments : CodeList {
    key code : String enum { 
        SCI = 'SCI';
        ENG = 'ENG';
        EXPL = 'EXPL';
        CMD = 'CMD';
        MED = 'MED';
        SEC = 'SEC';
        TRD = 'TRD';
    };
}

entity Positions : CodeList {
    key code : String enum { 
        CD = 'CD';
        CP = 'CP';
        AD = 'AD';
        EN = 'EN';
        MD = 'MD';
    };
}
