<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description texte="" courant="POUR i ALLANT_DE 0 A n-1"/>
    <extension extnom="inactif"/>
    <fonction fctetat="inactif" fctcode=""/>
    <F2 F2para="" F2lignes="" F2defaut="" F2etat="inactif"/>
    <repere repcode="-10#10#-10#10#2#2" repetat="inactif"/>
    <param epaisseurLigne="2" totalBoucles="5000000" maxBoucle="500000" arrondiAuto="vrai" epaisseurPoint="2" totalAffichages="1000" nbDecimales="8"/>
    <item algoitem="FONCTIONS_UTILISEES" code="200#declarationfonctions"/>
    <item algoitem="VARIABLES" code="100#declarationsvariables">
        <item algoitem="n EST_DU_TYPE NOMBRE" code="1#NOMBRE#n"/>
        <item algoitem="i EST_DU_TYPE NOMBRE" code="1#NOMBRE#i"/>
        <item algoitem="somme EST_DU_TYPE NOMBRE" code="1#NOMBRE#somme"/>
        <item algoitem="moyenne EST_DU_TYPE NOMBRE" code="1#NOMBRE#moyenne"/>
        <item algoitem="max EST_DU_TYPE NOMBRE" code="1#NOMBRE#max"/>
        <item algoitem="min EST_DU_TYPE NOMBRE" code="1#NOMBRE#min"/>
        <item algoitem="post_max EST_DU_TYPE NOMBRE" code="1#NOMBRE#post_max"/>
        <item algoitem="post_min EST_DU_TYPE NOMBRE" code="1#NOMBRE#post_min"/>
        <item algoitem="serie EST_DU_TYPE LISTE" code="1#LISTE#serie"/>
        <item algoitem="j EST_DU_TYPE NOMBRE" code="1#NOMBRE#j"/>
        <item algoitem="croit EST_DU_TYPE LISTE" code="1#LISTE#croit"/>
        <item algoitem="decroit EST_DU_TYPE LISTE" code="1#LISTE#decroit"/>
        <item algoitem="petit EST_DU_TYPE NOMBRE" code="1#NOMBRE#petit"/>
        <item algoitem="grand EST_DU_TYPE NOMBRE" code="1#NOMBRE#grand"/>
        <item algoitem="it EST_DU_TYPE NOMBRE" code="1#NOMBRE#it"/>
        <item algoitem="a EST_DU_TYPE NOMBRE" code="1#NOMBRE#a"/>
    </item>
    <item algoitem="DEBUT_ALGORITHME" code="101#debutalgo">
        <item algoitem="AFFICHER &quot;Entrer le nombre de termes que vous voulez manipuler&quot;" code="4#Entrer le nombre de termes que vous voulez manipuler#1"/>
        <item algoitem="LIRE n" code="2#n#pasliste"/>
        <item algoitem="a PREND_LA_VALEUR pow(n,2)" code="5#a#pow(n,2)#pasliste"/>
        <item algoitem="AFFICHER &quot;Entrer la valeur de chaque terme&quot;" code="4#Entrer la valeur de chaque terme#1"/>
        <item algoitem="somme PREND_LA_VALEUR 0" code="5#somme#0#pasliste"/>
        <item algoitem="POUR i ALLANT_DE 0 A n-1" code="12#i#0#n-1">
            <item algoitem="DEBUT_POUR" code="13#debutpour"/>
            <item algoitem="LIRE serie[i]" code="2#serie#i"/>
            <item algoitem="somme PREND_LA_VALEUR somme + serie[i]" code="5#somme#somme + serie[i]#pasliste"/>
            <item algoitem="FIN_POUR" code="14#finpour"/>
        </item>
        <item algoitem="AFFICHER &quot;La somme de tous ces termes est  &quot;" code="4#La somme de tous ces termes est  #0"/>
        <item algoitem="AFFICHER somme" code="3#somme#1#pasliste"/>
        <item algoitem="moyenne PREND_LA_VALEUR somme/n" code="5#moyenne#somme/n#pasliste"/>
        <item algoitem="AFFICHER &quot;La moyenne de tous ces termes est donc  &quot;" code="4#La moyenne de tous ces termes est donc  #0"/>
        <item algoitem="AFFICHER moyenne" code="3#moyenne#1#pasliste"/>
        <item algoitem="max PREND_LA_VALEUR serie[0]" code="5#max#serie[0]#pasliste"/>
        <item algoitem="min PREND_LA_VALEUR serie[0]" code="5#min#serie[0]#pasliste"/>
        <item algoitem="POUR i ALLANT_DE 0 A n-2" code="12#i#0#n-2">
            <item algoitem="DEBUT_POUR" code="13#debutpour"/>
            <item algoitem="SI (serie[i]&lt;serie[i+1]) ALORS" code="6#serie[i]&lt;serie[i+1]">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="SI (serie[i]&lt;min) ALORS" code="6#serie[i]&lt;min">
                    <item algoitem="DEBUT_SI" code="7#debutsi"/>
                    <item algoitem="min PREND_LA_VALEUR serie[i]" code="5#min#serie[i]#pasliste"/>
                    <item algoitem="FIN_SI" code="8#finsi"/>
                </item>
                <item algoitem="SI (max&lt;serie[i+1]) ALORS" code="6#max&lt;serie[i+1]">
                    <item algoitem="DEBUT_SI" code="7#debutsi"/>
                    <item algoitem="max PREND_LA_VALEUR serie[i+1]" code="5#max#serie[i+1]#pasliste"/>
                    <item algoitem="FIN_SI" code="8#finsi"/>
                </item>
                <item algoitem="FIN_SI" code="8#finsi"/>
                <item algoitem="SINON" code="9#sinon">
                    <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                    <item algoitem="SI (max&lt;serie[i]) ALORS" code="6#max&lt;serie[i]">
                        <item algoitem="DEBUT_SI" code="7#debutsi"/>
                        <item algoitem="max PREND_LA_VALEUR serie[i]" code="5#max#serie[i]#pasliste"/>
                        <item algoitem="FIN_SI" code="8#finsi"/>
                    </item>
                    <item algoitem="SI (serie[i+1]&lt;min) ALORS" code="6#serie[i+1]&lt;min">
                        <item algoitem="DEBUT_SI" code="7#debutsi"/>
                        <item algoitem="min PREND_LA_VALEUR serie[i+1]" code="5#min#serie[i+1]#pasliste"/>
                        <item algoitem="FIN_SI" code="8#finsi"/>
                    </item>
                    <item algoitem="FIN_SINON" code="11#finsinon"/>
                </item>
            </item>
            <item algoitem="FIN_POUR" code="14#finpour"/>
        </item>
        <item algoitem="AFFICHER &quot;Le maximum de tous ces termes est &quot;" code="4#Le maximum de tous ces termes est #0"/>
        <item algoitem="AFFICHER max" code="3#max#1#pasliste"/>
        <item algoitem="AFFICHER &quot;Le minimum de tous ces termes est &quot;" code="4#Le minimum de tous ces termes est #0"/>
        <item algoitem="AFFICHER min" code="3#min#1#pasliste"/>
        <item algoitem="AFFICHER &quot;De départ à 0,&quot;" code="4#De départ à 0,#1"/>
        <item algoitem="AFFICHER &quot;Ce maximum a pour position:&quot;" code="4#Ce maximum a pour position:#1"/>
        <item algoitem="POUR i ALLANT_DE 0 A n-1" code="12#i#0#n-1">
            <item algoitem="DEBUT_POUR" code="13#debutpour"/>
            <item algoitem="croit[i] PREND_LA_VALEUR serie[i]" code="5#croit#serie[i]#i"/>
            <item algoitem="SI (serie[i]==max) ALORS" code="6#serie[i]==max">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="post_max PREND_LA_VALEUR i" code="5#post_max#i#pasliste"/>
                <item algoitem="AFFICHER post_max" code="3#post_max#1#pasliste"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="FIN_POUR" code="14#finpour"/>
        </item>
        <item algoitem="AFFICHER &quot;Ce minimum a pour position:&quot;" code="4#Ce minimum a pour position:#1"/>
        <item algoitem="POUR i ALLANT_DE 0 A n-1" code="12#i#0#n-1">
            <item algoitem="DEBUT_POUR" code="13#debutpour"/>
            <item algoitem="decroit[i] PREND_LA_VALEUR serie[i]" code="5#decroit#serie[i]#i"/>
            <item algoitem="SI (serie[i]==min) ALORS" code="6#serie[i]==min">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="post_min PREND_LA_VALEUR i" code="5#post_min#i#pasliste"/>
                <item algoitem="AFFICHER post_min" code="3#post_min#1#pasliste"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="FIN_POUR" code="14#finpour"/>
        </item>
    </item>
    <item algoitem="FIN_ALGORITHME" code="102#finalgo"/>
</Algo>
