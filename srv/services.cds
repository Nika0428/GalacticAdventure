using { sap.capire.space as my } from '../db/schema';
using { cuid, managed } from '@sap/cds/common';

service FleetService @(requires: 'authenticated-user') {

  entity Spacefarers @(Capabilities.DraftRoot) as projection on my.Spacefarers;

  entity Missions @(Capabilities.DraftRoot) as projection on my.Missions;

  action embarkOnAdventure(spacefarerId: UUID) returns String;
}
