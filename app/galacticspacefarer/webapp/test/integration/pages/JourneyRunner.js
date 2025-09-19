sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"galacticspacefarer/test/integration/pages/SpacefarersList",
	"galacticspacefarer/test/integration/pages/SpacefarersObjectPage",
	"galacticspacefarer/test/integration/pages/MissionsObjectPage"
], function (JourneyRunner, SpacefarersList, SpacefarersObjectPage, MissionsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('galacticspacefarer') + '/test/flp.html#app-preview',
        pages: {
			onTheSpacefarersList: SpacefarersList,
			onTheSpacefarersObjectPage: SpacefarersObjectPage,
			onTheMissionsObjectPage: MissionsObjectPage
        },
        async: true
    });

    return runner;
});

