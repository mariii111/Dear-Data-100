PImage WorldMap;

String[] students = {
  "Pakistani,Economics,Male,Yes,2",
  "Somali,Economics,Male,Yes,2",
  "Somali,Computer Science,Male,Yes,1",
  "Afghan,Maths w Data Science,Male,No,3",
  "Pakistani,Law,Female,No,3",
  "Bengali,Psychology,Female,No,3",
  "Pakistani,Psychology,Female,Yes,3",
  "Bengali,Psychology,Female,No,3",
  "Bengali,Economics,Female,Yes,2",
  "Kurdish,Finance,male,Yes,1",
  "Moldova,Finance,Female,No,1",
  "Moroccan,Law,Female,No,2",
  "Algerian,Law,Female,No,2",
  "Somali,Midwifery,Female,Yes,2",
  "Eritrean,Midwifery,Female,Yes,2",
  "Bengali,Psychology,Female,Yes,1",
  "Algerian,Speech & Language Therapy,Female,Yes,1",
  "Pakistani,Sociology w Criminology,Female,No,1",
  "Somali,Economics & Accounting,Female,No,1",
  "Moroccan,Midwifery,Female,No,2",
  "Uganda,Speech & Language Therapy,Male,Yes,3",
  "Ghana,Accounting & Finance,Male,Yes,3",
  "Jamaican,IR & Politics,Male,No,2",
  "Sierra Leonne,Psychology w Criminology,Female,1",
  "Ghanaian,Economics w Accounting,Male,No,1",

void setup(){
  size(1100,800);
  
  WorldMap=loadImage("WorldMap.jpg");
  image(WorldMap,0,0, 1100, 800);
  noLoop();
}


  
  
