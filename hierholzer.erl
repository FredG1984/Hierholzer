-module(hierholzer).
-export([hierholzer/1]).

% cd("C:/Users/fred/Desktop/Erlang Übung").
% cd("D:/Sicherheit/Hierholzer").
% cd("F:/Sicherheit/Hierholzer").   
% cd("Z:/GKA Vorbereitung").      

% c(hierholzer).
% c(hierholzer,[debug_info]).
% debugger:start().

% hierholzer:hierholzer(graph_11).      
% hierholzer:hierholzer([11,55,55,11,22,33,33,22,33,44,44,33,33,66,66,33,55,66,66,55]).  
% hierholzer:hierholzer([11,22,11,33,11,44,11,55,11,66,22,33,22,44,22,55,22,66,33,44,33,55,33,66,44,55,44,66,55,66]).                                                                                                                                                                              
% hierholzer:hierholzer(adtgraph:getVertices(adtgraph:importG(graph_11,ud))).

%hierholzer(Filename) -> adtgraph:importG(Filename,d).

hierholzer(Filename) ->
IsTypeOf = util:type_is(Filename),
if
 IsTypeOf == atom -> init(adtgraph:importG(Filename,ud));
 true -> initList1(adtgraph:createG([ud]),Filename,Filename)                                                                                                                  
end.


%-------------------------------------------------------------------------------------------------------------------------------
% initialisiere eine Instanzvariable
%-------------------------------------------------------------------------------------------------------------------------------

init(Adtgraph) -> waehlebeliebigenknotenperkosten(adtgraph:setAtV(Adtgraph,0,index,0)).

initList1(Adtgraph,Eulertour1,Eulertour2) -> initList1(adtgraph:setAtV(Adtgraph,0,index,0),Eulertour1,Eulertour2,0).
initList1(Adtgraph,[],Eulertour2,_Flag) -> initList2(Adtgraph,Eulertour2,Eulertour2);
initList1(AG,[H|T],Eulertour2,Flag) ->
_Testausgabe = adtgraph:getEdges(AG),                                                             %Debugger Check
 case Flag of
    0 -> initList1(adtgraph:addVertex(AG,H),T,Eulertour2,Flag)
 end.

initList2(Adtgraph,Eulertour1,Eulertour2) -> initList2(Adtgraph,Eulertour1,Eulertour2,0).
initList2(Adtgraph,[],Eulertour2,_Flag) -> waehlebeliebigenknotenperkostenList(Adtgraph,Eulertour2,Eulertour2);
initList2(AG,[K1,K2|TK],EG2,Flag) ->
_Testausgabe = adtgraph:getEdges(AG),                                                             %Debugger Check
case Flag of
   0 -> initList2(adtgraph:addEdge(AG,K1,K2),TK,EG2,Flag+1);
   1 -> initList2(adtgraph:addEdge(AG,K2,K1),TK,EG2,0)
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Wählt eine Knoten aus der Menge des Graphen
%-------------------------------------------------------------------------------------------------------------------------------

waehlebeliebigenknotenperkosten(Adtgraph) -> waehlebeliebigenknotenperkosten(adtgraph:setAtV(Adtgraph,0,neuesenke,0),adtgraph:getEdges(Adtgraph),0,0,0).
waehlebeliebigenknotenperkosten(AG,[],_Quelle,Senke,_Schritte) -> start_knoten_setzten(AG,Senke);
waehlebeliebigenknotenperkosten(AG,[H1,H2|T],Qu,Se,S) ->

case S of
   0 -> waehlebeliebigenknotenperkosten(AG,T,Qu,Se,S+1);
   1 -> waehlebeliebigenknotenperkosten(AG,T,H1,H2,S+1);
   2 -> waehlebeliebigenknotenperkosten(AG,T,Qu,Se,S)
end.

waehlebeliebigenknotenperkostenList(Adtgraph,Eulertour1,Eulertour2) -> waehlebeliebigenknotenperkostenList(adtgraph:setAtV(Adtgraph,0,neuesenke,0),Eulertour1,Eulertour2,0,0,0).
waehlebeliebigenknotenperkostenList(AG,[],ET2,_Quelle,Senke,_Schritte) -> start_knoten_setztenList(AG,ET2,Senke);%start_knoten_setzten(AG,Senke);
waehlebeliebigenknotenperkostenList(AG,[H1,H2|T],ET2,Qu,Se,S) ->

case S of
   0 -> waehlebeliebigenknotenperkostenList(AG,T,ET2,Qu,Se,S+1);
   1 -> waehlebeliebigenknotenperkostenList(AG,T,ET2,H1,H2,S+1);
   2 -> waehlebeliebigenknotenperkostenList(AG,T,ET2,Qu,Se,S)
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Setze den Start Knoten
%-------------------------------------------------------------------------------------------------------------------------------

start_knoten_setzten(Adtgraph,Quelle) -> start_knoten_setzten(adtgraph:setAtV(Adtgraph,0,index,adtgraph:getValV(Adtgraph,0,index)+1),Quelle,0).
start_knoten_setzten(AG,Q,Flag) ->
Index = adtgraph:getValV(AG,0,index),
case Flag of                                                                                                                                                            %setAtV geht nicht ausserhalb des Methoden rumpfes
    0 ->  start_knoten_setzten(adtgraph:setAtV(AG,Q,vo,Index),Q,Flag+1);
	1 ->  start_knoten_setzten(adtgraph:setAtV(AG,Index,zyklusliste,[]),Q,Flag+1);
	2 ->  start_knoten_setzten(adtgraph:setAtV(AG,0,neuesenke,adtgraph:getValV(AG,0,neuesenke)),Q,Flag+1);
	3 ->  start_knoten_setzten(adtgraph:setAtV(AG,0,zaehler,1),Q,Flag+1);
	4 ->  gehe_zum_naechsten(adtgraph:setAtV(AG,Index,besucht,0),Q,adtgraph:getIncident(AG,Q))
end.


start_knoten_setztenList(Adtgraph,Eulertour,Quelle) -> start_knoten_setztenList(adtgraph:setAtV(Adtgraph,0,index,adtgraph:getValV(Adtgraph,0,index)+1),Eulertour,Quelle,0).
start_knoten_setztenList(AG,Eulertour,Q,Flag) ->
Index = adtgraph:getValV(AG,0,index),
case Flag of                                                                                                                                                            %setAtV geht nicht ausserhalb des Methoden rumpfes
    0 ->  start_knoten_setztenList(adtgraph:setAtV(AG,Q,vo,Index),Eulertour,Q,Flag+1);
	1 ->  start_knoten_setztenList(adtgraph:setAtV(AG,Index,zyklusliste,[]),Eulertour,Q,Flag+1);
	2 ->  start_knoten_setztenList(adtgraph:setAtV(AG,0,neuesenke,adtgraph:getValV(AG,0,neuesenke)),Eulertour,Q,Flag+1);
	3 ->  start_knoten_setztenList(adtgraph:setAtV(AG,0,zaehler,1),Eulertour,Q,Flag+1);
	4 ->  gehe_zum_naechstenList(adtgraph:setAtV(AG,Index,besucht,0),Q,adtgraph:getIncident(AG,Q))
end.


%-------------------------------------------------------------------------------------------------------------------------------
% Geht zur nächsten Ecke
%-------------------------------------------------------------------------------------------------------------------------------

gehe_zum_naechsten(Adtgraph,Quelle,[_Q1,S1|_T]) -> prueffe_eck(Adtgraph,Quelle,S1,adtgraph:getIncident(Adtgraph,Quelle)).

gehe_zum_naechstenList(Adtgraph,Quelle,[_Q1,S1|_T]) -> prueffe_eck(Adtgraph,Quelle,S1,adtgraph:getIncident(Adtgraph,Quelle)). %[]. %prueffe_eck(Adtgraph,Quelle,S1,adtgraph:getIncident(Adtgraph,Quelle)).

%-------------------------------------------------------------------------------------------------------------------------------
% Prüfft ob die Ecke besucht wurde
%-------------------------------------------------------------------------------------------------------------------------------

prueffe_eck(Adtgraph,Quelle,Senke,AbgehendeKanten) -> prueffe_eck(Adtgraph,Quelle,Senke,AbgehendeKanten,0).
prueffe_eck(AG,Q,_S,[],NeuS) -> markierenachfolger(AG,Q,NeuS);        %habe versucht die bei Prüffe Ecken die Anzahl der freien Kanten zubestimmen hat nicht geklappt
prueffe_eck(AG,Q,S,[_Q1,S1|T],_NeuS) ->
Index = adtgraph:getValV(AG,0,index),
CheckBesuchteKanten1 = adtgraph:getValE(AG,Q,S1,besuchtekanten),
NeueSenke = adtgraph:getValV(AG,0,neuesenke),
NachfolgerS = adtgraph:getValV(AG,S1,nachfolger),
VorgaengerS = adtgraph:getValV(AG,S1,vorgaenger),
StartEck = adtgraph:getValV(AG,S1,vo),
KantenAnzQ = anzfreierKanten(AG,adtgraph:getIncident(AG,Q)),																																		%Laufzeit O von N hoch 4
KantenAnzS = anzfreierKanten(AG,adtgraph:getIncident(AG,S1)),
AnzahlBesuchterEcken = anzderbesuchtenEcken(AG,adtgraph:getVertices(AG)),
AnzahlderEcken = zaehleallecken(AG,adtgraph:getVertices(AG)),
if
	AnzahlderEcken == AnzahlBesuchterEcken, KantenAnzQ >= 2, KantenAnzS >= 2, CheckBesuchteKanten1 == nil, Index == StartEck  -> prueffe_ob_es_sich_in_der_starteck(AG,Q,S1);							%prioitäten setzten der Code wird seqeunziell abgearbeitet 
	AnzahlderEcken == AnzahlBesuchterEcken, KantenAnzQ >= 2, KantenAnzS >= 2, CheckBesuchteKanten1 == nil -> markierenachfolger(AG,Q,S1);
	CheckBesuchteKanten1 == nil, Index == StartEck  -> prueffe_ob_es_sich_in_der_starteck(AG,Q,S1);
	StartEck /= nil , StartEck > 0 -> prueffe_eck(AG,Q,S,T,S1); 	
	KantenAnzQ >= 2, KantenAnzS >= 2, CheckBesuchteKanten1 == nil, VorgaengerS == nil, NachfolgerS == nil -> markierenachfolger(AG,Q,S1);																																										% brauche eine hilfsfunktion die Prüfft wieviel noch nichtdurchlaufen Kanten existieren  
	NeueSenke /= 0 -> markierenachfolger(AG,Q,NeueSenke);										
	KantenAnzQ < 2; KantenAnzS < 2, CheckBesuchteKanten1 == nil -> prueffe_eck(AG,Q,S,T,S1);								%AussagenLogik A oder B und C												%Problem ist da wenn die Startecke an eine Ecke beginnt die schonmal besucht wurde können die Zyklen so gebildet werden das Ecken nicht erreicht werden	
	CheckBesuchteKanten1 /= nil -> prueffe_eck(AG,Q,S,T,S1)  ;
	true -> prueffe_eck(AG,Q,S,T,S1)   
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Geht zum nächsten Knotern und prueft ob der Knoten besucht wurde
%-------------------------------------------------------------------------------------------------------------------------------

markierenachfolger(Adtgraph,Quelle,Senke) ->
IsMarked = adtgraph:getValV(Adtgraph,Quelle,nachfolger),
CheckBesuchteKanten1 = adtgraph:getValE(Adtgraph,Quelle,Senke,besuchtekanten),
if
	IsMarked /= Senke, CheckBesuchteKanten1 == nil -> markierenachfolger(adtgraph:setAtV(Adtgraph,Quelle,nachfolger,Senke),Quelle,Senke);																																				% weg geht von 33 zu 11 jedoch markiert er trozdem bei 11 33 als nachfolger -> musste Quelle mit Senke vertauschen
    true -> markierevorgaenger(Adtgraph,Quelle,Senke)
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Setze den Start markie den Vorgänger
%-------------------------------------------------------------------------------------------------------------------------------
markierevorgaenger(AG,Q,S) -> markierevorgaenger(AG,Q,S,0).
markierevorgaenger(AG,Q,S,Flag) ->
Index = adtgraph:getValV(AG,0,index),
ZyklusSignal = adtgraph:getValV(AG,Index,zyklus),
if 
	ZyklusSignal == 1, Flag == 0 -> markierevorgaenger(adtgraph:setAtE(AG,Q,S,besuchtekanten,adtgraph:getValV(AG,Index,besucht)+1),Q,S,Flag+1);
	ZyklusSignal == 1, Flag == 1 -> prueffe_ob_k_eine_eulertour_ist(adtgraph:setAtV(AG,Index,zyklusliste,adtgraph:getValV(AG,Index,zyklusliste)++[Q,S]),adtgraph:getValV(adtgraph:setAtV(AG,S,vorgaenger,Q),Index,zyklusliste));														%beim setzten der vorgaenger und nachfolger können die beim setzten neuer knoten überschrieben werden
	true -> case Flag of
		0 -> markierevorgaenger(adtgraph:setAtV(AG,S,vorgaenger,Q),Q,S,Flag+1);
		1 -> markieredie_besuchtekante(AG,Q,S)
	end
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Markiert die Besuchten Kanten 
%-------------------------------------------------------------------------------------------------------------------------------

markieredie_besuchtekante(Adtgraph,Quelle,Senke) -> markieredie_besuchtekante(Adtgraph,Quelle,Senke,adtgraph:getValV(Adtgraph,adtgraph:getValV(Adtgraph,0,index),besucht),0,[]).
markieredie_besuchtekante(AG,Q,S,AnzBesuchterKanten,Flag,List) ->
Index = adtgraph:getValV(AG,0,index),
case Flag of
 0 -> markieredie_besuchtekante(adtgraph:setAtE(AG,Q,S,besuchtekanten,adtgraph:getValV(AG,Index,besucht)+1),Q,S,AnzBesuchterKanten,Flag+1,List);
 1 -> markieredie_besuchtekante(adtgraph:setAtV(AG,Index,besucht,adtgraph:getValV(AG,Index,besucht)+1),Q,S,AnzBesuchterKanten,Flag+1,List);
 2 -> markieredie_besuchtekante(adtgraph:setAtV(AG,0,neuesenke,0),Q,S,AnzBesuchterKanten,Flag+1,List);
 3 -> gehe_zum_naechsten(adtgraph:setAtV(AG,Index,zyklusliste,adtgraph:getValV(AG,Index,zyklusliste)++[Q,S]),S,adtgraph:getIncident(AG,S))                                                                                                            %kucken ob auch die markierten besuchte Kanten erkennt
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Prüffe ob die Ecke die Start ecke Ist
%-------------------------------------------------------------------------------------------------------------------------------

prueffe_ob_es_sich_in_der_starteck(Adtgraph,Vorgaenger,Knoten) -> 
GefundenerStartknoten = adtgraph:getValV(Adtgraph,Knoten,vo),
Index = adtgraph:getValV(Adtgraph,0,index),
if
   GefundenerStartknoten == Index -> markierenachfolger(adtgraph:setAtV(Adtgraph,Index,zyklus,1),Vorgaenger,Knoten);
   true -> gehe_zum_naechsten(Adtgraph,Vorgaenger,adtgraph:getIncident(Adtgraph,Vorgaenger))
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Prüffe ob K eine Eulertour ist
%-------------------------------------------------------------------------------------------------------------------------------

prueffe_ob_k_eine_eulertour_ist(Adtgraph,[H1,H2|T]) -> prueffe_ob_k_eine_eulertour_ist(Adtgraph,[H1,H2|T],adtgraph:getIncident(Adtgraph,H2),0).
prueffe_ob_k_eine_eulertour_ist(AG,[],[],_Flag) -> gebe_eultertour_aus(AG,adtgraph:getVertices(AG),adtgraph:getValV(AG,adtgraph:getValV(AG,0,index),zyklusliste),adtgraph:getValV(AG,0,zaehler));                                               % ? ziemlich nützlich bei Refactorn
prueffe_ob_k_eine_eulertour_ist(AG,[_H1,H2|T],[],_Flag) -> prueffe_ob_k_eine_eulertour_ist(AG,T,adtgraph:getIncident(AG,H2),0);
prueffe_ob_k_eine_eulertour_ist(AG,El,[Q,S|T],Flag) ->
Index = adtgraph:getValV(AG,0,index),
CheckBesuchteKanten1 = adtgraph:getValE(AG,Q,S,besuchtekanten),
NachfolgerS = adtgraph:getValV(AG,S,nachfolger),
VorgaengerS = adtgraph:getValV(AG,S,vorgaenger),
KantenAnzQ = anzfreierKanten(AG,adtgraph:getIncident(AG,Q)),
KantenAnzS = anzfreierKanten(AG,adtgraph:getIncident(AG,S)),
if	
 KantenAnzQ >= 2, KantenAnzS >= 2, CheckBesuchteKanten1 == nil, VorgaengerS == nil, NachfolgerS == nil -> start_knoten_setzten(adtgraph:setAtV(adtgraph:setAtV(AG,0,neuesenke,S),Index,zyklus,0),Q);																																										% brauche eine hilfsfunktion die Prüfft wieviel noch nichtdurchlaufen Kanten existieren  																																																						%um ein Zyklus zu bilden müssen in einen Vollständig ZusammenhängenGraphen die Ecken einer Kante mindestens 2 abgehnde Kanten besitzen die noch nicht Besucht wurden
 KantenAnzQ < 2; KantenAnzS < 2, CheckBesuchteKanten1 == nil -> prueffe_ob_k_eine_eulertour_ist(AG,El,T,Flag);														%AussagenLogik A oder B und C												%Problem ist da wenn die Startecke an eine Ecke beginnt die schonmal besucht wurde können die Zyklen so gebildet werden das Ecken nicht erreicht werden	
 CheckBesuchteKanten1 /= nil -> prueffe_ob_k_eine_eulertour_ist(AG,El,T,Flag);
 true -> prueffe_ob_k_eine_eulertour_ist(AG,El,T,Flag) 
end.

%-----------------------------------------------------------------------------------------------------------------------------------
% Gibt die Eulertour aus																													
%-----------------------------------------------------------------------------------------------------------------------------------

gebe_eultertour_aus(AG,Vertices,Zyklen,Index) -> gebe_eultertour_aus(AG,Vertices,Zyklen,Index,[]).
gebe_eultertour_aus(_AG,[],Zyklen,_I,_Eulertour) -> Ausgabe = "Finaleulertour:"++util:list2string(["["]++Zyklen++["]"])++" \n",
util:logging('HiHoTour.log',Ausgabe), Zyklen; 
gebe_eultertour_aus(AG,[H|T],Zyklen,I,Eulertour) ->
StartEck = adtgraph:getValV(AG,H,vo),
if
  I == 1, I == StartEck ->
  Teilzyklus = adtgraph:getValV(AG,StartEck,zyklusliste),
  Ausgabe = "Teilzyklus: "++["vo: "]++[util:to_String(StartEck)]++util:list2string(["["]++Teilzyklus++["]"]),
  util:logging('HiHoTour.log',Ausgabe),
  baue_eulertour_auf(adtgraph:setAtV(AG,0,zaehler,adtgraph:getValV(AG,0,zaehler)+1),adtgraph:getVertices(AG),adtgraph:getValV(AG,StartEck,zyklusliste),I);
  I == StartEck ->
  Teilzyklus = adtgraph:getValV(AG,StartEck,zyklusliste),
  Ausgabe = "Teilzyklus: "++["vo: "]++[util:to_String(StartEck)]++util:list2string(["["]++Teilzyklus++["]"]),
  util:logging('HiHoTour.log',Ausgabe),
  baue_eulertour_auf(adtgraph:setAtV(AG,0,zaehler,adtgraph:getValV(AG,0,zaehler)+1),adtgraph:getVertices(AG),Zyklen,I);
  true -> gebe_eultertour_aus(AG,T,Zyklen,I,Eulertour)
end.

%-----------------------------------------------------------------------------------------------------------------------------------
% Baut die Eulertur auf																														
%-----------------------------------------------------------------------------------------------------------------------------------

baue_eulertour_auf(AG,Vertices,Zyklen,Index) -> baue_eulertour_auf(AG,Vertices,Zyklen,Index,[],1,0).
baue_eulertour_auf(AG,V,[],_I,Eulertour,_N,_Signal) -> gebe_eultertour_aus(AG,V,Eulertour,adtgraph:getValV(AG,0,zaehler)); 
baue_eulertour_auf(AG,V,[H|T],I,ET,N,Sig) -> 
StartEck =  adtgraph:getValV(AG,H,vo),
Zaehler = adtgraph:getValV(AG,0,zaehler),
if
  Sig == 0, Zaehler == StartEck -> baue_eulertour_auf(adtgraph:setAtV(AG,0,zaehler,adtgraph:getValV(AG,0,zaehler)),V,T,I,ET++adtgraph:getValV(AG,StartEck,zyklusliste),N,Sig+1);
  true -> baue_eulertour_auf(AG,V,T,I,ET++[H],N,Sig)
end.

%-----------------------------------------------------------------------------------------------------------------------------------
% Hilfsfunktion prüft die Anzahl freier Wege																														
%-----------------------------------------------------------------------------------------------------------------------------------
anzfreierKanten(AG,Knotenliste) -> anzfreierKanten(AG,Knotenliste,0).
anzfreierKanten(_AG,[],N) -> N;
anzfreierKanten(AG,[Q,S|T],N) ->
CheckBesuchteKanten1 = adtgraph:getValE(AG,Q,S,besuchtekanten),
if
   CheckBesuchteKanten1 == nil -> anzfreierKanten(AG,T,N+1);
   true -> anzfreierKanten(AG,T,N)
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Hilfsfunktion Zählt die Anzahl der besuchter Ecken
%-------------------------------------------------------------------------------------------------------------------------------
anzderbesuchtenEcken(AG,Knotenliste) -> anzderbesuchtenEcken(AG,Knotenliste,0).
anzderbesuchtenEcken(_AG,[],N) -> N;
anzderbesuchtenEcken(AG,[H|T],N) ->
Nachfolger = adtgraph:getValV(AG,H,nachfolger),
Vorgaenger = adtgraph:getValV(AG,H,vorgaenger),
StartEck = adtgraph:getValV(AG,H,vo),
if
   Vorgaenger /= nil -> anzderbesuchtenEcken(AG,T,N+1); 		
   StartEck /= nil -> anzderbesuchtenEcken(AG,T,N+1); 																										
   Nachfolger /=nil, Vorgaenger /= nil -> anzderbesuchtenEcken(AG,T,N+1);										% funktioniert nicht bei jeden Knoten der erste Startknoten hat schein bar kein vorgänger
   true -> anzderbesuchtenEcken(AG,T,N)
end.

%-------------------------------------------------------------------------------------------------------------------------------
% Hilfsfunktion Zählt die Anzahl der Ecken
%-------------------------------------------------------------------------------------------------------------------------------
zaehleallecken(AG,Vertices) -> zaehleallecken(AG,Vertices,0).
zaehleallecken(_AG,[],Anz) -> Anz;
zaehleallecken(AG,[_H|T],Anz) -> zaehleallecken(AG,T,Anz+1).





