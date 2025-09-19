using FleetService as service from '../../srv/services';

annotate service.Spacefarers with @(
    Capabilities.DraftRoot : true,

    UI.PresentationVariant : {
        MaxItems : 20
    },

    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : name,
                @UI.Editable : true
            },
            {
                $Type : 'UI.DataField',
                Value : species
            },
            {
                $Type : 'UI.DataField',
                Value : homeworld
            },
            {
                $Type : 'UI.DataField',
                Value : originPlanet
            },
            {
                $Type : 'UI.DataField',
                Value : stardustCollection,
                @UI.Editable : true
            },
            {
                $Type : 'UI.DataField',
                Value : wormholeNavigationSkill,
                @UI.Editable : true
            },
            {
                $Type : 'UI.DataField',
                Label : 'spacesuitColor_code',
                Value : spacesuitColor_code,
                @UI.Editable : true
            },
            {
                $Type : 'UI.DataField',
                Label : 'allegiance_code',
                Value : allegiance_code
            },
            {
                $Type : 'UI.DataField',
                Label : 'lightsaberColor_code',
                Value : lightsaberColor_code
            },
            {
                $Type : 'UI.DataField',
                Label : 'forceAffinity_code',
                Value : forceAffinity_code
            },
            {
                $Type : 'UI.DataField',
                Label : 'rank_code',
                Value : rank_code
            },
            {
                $Type : 'UI.DataField',
                Label : 'armorType',
                Value : armorType
            },
            {
                $Type : 'UI.DataField',
                Label : 'droidCompanion',
                Value : droidCompanion
            },
            {
                $Type : 'UI.DataField',
                Label : 'lineage',
                Value : lineage
            },
            {
                $Type : 'UI.DataField',
                Value : midiChlorianCount
            },
            {
                $Type : 'UI.DataField',
                Label : 'forcePowerSpecialty_code',
                Value : forcePowerSpecialty_code
            },
            {
                $Type : 'UI.DataField',
                Label : 'starfighterKills_code',
                Value : starfighterKills_code
            },
            {
                $Type : 'UI.DataField',
                Label : 'darkSideTemptationLevel_code',
                Value : darkSideTemptationLevel_code
            },
            {
                $Type : 'UI.DataField',
                Label : 'diplomacyRating_code',
                Value : diplomacyRating_code
            },
            {
                $Type : 'UI.DataField',
                Label : 'department_code',
                Value : department_code,
                @UI.Editable : true
            },
            {
                $Type : 'UI.DataField',
                Label : 'position_code',
                Value : position_code,
                @UI.Editable : true
            }
        ],
    },

    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup'
        }
    ],

    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : name
        },
        {
            $Type : 'UI.DataField',
            Value : species
        },
        {
            $Type : 'UI.DataField',
            Value : homeworld
        },
        {
            $Type : 'UI.DataField',
            Value : originPlanet
        },
        {
            $Type : 'UI.DataField',
            Value : stardustCollection
        }
    ]
);
