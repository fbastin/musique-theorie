#!/usr/bin/env python3
"""
Les doigtés du piano : les gammes, les accords plaqués et la basse du style
clavier. Les doigts se comptent de 1, le pouce, à 5, le petit doigt, aux deux
mains.

Le doigté dépend du clavier, non de l'orthographe : mi dièse est la touche
blanche de fa, do bémol celle de si. Une gamme se range donc par la touche de
sa tonique (sa hauteur modulo 12), et la bémol mineur prend le doigté de sol
dièse mineur.

    python3 outils/doigtes.py     # les vérifications seules
"""
from gammes import Note, gamme, note_de, TONALITES

TOUCHES_NOIRES = {1, 3, 6, 8, 10}


def noire(note):
    return note.hauteur % 12 in TOUCHES_NOIRES


# ---------------------------------------------------------------------------
# Les gammes
# ---------------------------------------------------------------------------
# Les doigtés traditionnels, sur une octave en montant, tonique comprise aux
# deux bouts : (main droite, main gauche), par touche de la tonique (0 = do,
# 1 = do dièse ou ré bémol…). Le 5 ne sert qu'aux extrémités : en haut à la
# main droite, en bas à la main gauche.
DO = ("12312345", "54321321")              # do, sol, ré, la, mi majeurs…
SI = ("12312345", "43214321")              # si, et do bémol, majeurs ; si mineur
FA = ("12341234", "54321321")
DOIGTES_GAMMES = {
    "majeure": {0: DO, 7: DO, 2: DO, 9: DO, 4: DO, 11: SI,
                6: ("23412312", "43213214"), 1: ("23123412", "32143213"),
                8: ("34123123", "32143213"), 3: ("31234123", "32143213"),
                10: ("21231234", "32143213"), 5: FA},
    "mineure naturelle": {9: DO, 4: DO, 2: DO, 7: DO, 0: DO, 11: SI, 5: FA,
                          6: ("34123123", "43213214"), 1: ("34123123", "32143213"),
                          8: ("34123123", "32132143"), 3: ("31234123", "21432132"),
                          10: ("21231234", "21321432")},
    "mineure harmonique": {9: DO, 4: DO, 2: DO, 7: DO, 0: DO, 11: SI, 5: FA,
                           6: ("34123123", "43213214"), 1: ("34123123", "32143213"),
                           8: ("34123123", "32143213"), 3: ("31234123", "21432132"),
                           10: ("21231234", "21321432")},
    "mineure mélodique": {9: DO, 4: DO, 2: DO, 7: DO, 0: DO, 11: SI, 5: FA,
                          6: ("23123412", "43213214"), 1: ("23123412", "32143213"),
                          8: ("34123123", "32143213"), 3: ("31234123", "21432132"),
                          10: ("21231234", "21321432")},
}

# La table de Robert Kelley (« Scale Fingering Chart », robertkelleyphd.com),
# telle qu'elle s'écrit : un motif d'octave qui se répète, la dernière note
# portant le doigt de la tonique suivante. Les variantes qu'elle donne entre
# parenthèses suivent un « | ». La mineure mélodique n'y est qu'en montant.
KELLEY = {
    "majeure": {0: ("12312341", "14321321"), 7: ("12312341", "32132143"),
                2: ("12312341", "21432132"), 9: ("12312341", "21321432"),
                4: ("12312341", "14321321"), 11: ("12312341", "13214321"),
                6: ("23412312", "43213214"), 1: ("23123412", "32143213"),
                8: ("34123123", "32143213"), 3: ("31234123", "32143213"),
                10: ("41231234", "32143213"), 5: ("12341231", "32143213")},
    "mineure naturelle": {9: ("12312341", "14321321"), 4: ("34123123", "14321321"),
                          11: ("34123123", "13214321"), 6: ("34123123", "43213214"),
                          1: ("34123123", "32143213"), 8: ("34123123", "32132143"),
                          3: ("31234123", "21432132"), 10: ("41231234", "21321432"),
                          5: ("12341231", "21321432"),
                          0: ("12312341", "21321432|14321321"),
                          7: ("23412312|12312341", "21321432|14321321"),
                          2: ("23123412|12312341", "21321432|14321321")},
    "mineure harmonique": {9: ("12312341", "32132143"), 4: ("12312341", "14321321"),
                           11: ("12312341", "13214321"), 6: ("34123123", "43213214"),
                           1: ("34123123", "32143213"), 8: ("34123123", "32143213"),
                           3: ("31234123", "21432132"), 10: ("41231234", "21321432"),
                           5: ("12341231", "21321432"),
                           0: ("12312341|23412312", "21321432|14321321"),
                           7: ("12312341", "21321432|14321321"),
                           2: ("12312341", "21321432|14321321")},
    "mineure mélodique": {9: ("12312341", "21321432|14321321"), 4: ("12312341", "14321321"),
                          11: ("12312341", "13214321"), 6: ("23123412", "43213214"),
                          1: ("23123412", "32143213"), 8: ("34123123", "32143213"),
                          3: ("31234123", "21432132"),
                          10: ("41231234", "21432132|21321432"),
                          5: ("12341231", "21432132"),
                          0: ("12312341|23412312", "21432132|14321321"),
                          7: ("12312341", "21432132|14321321"),
                          2: ("12312341", "32132143|14321321")},
}

# Là où le guide garde le doigté traditionnel que la table de Kelley remplace,
# pour aligner les pouces des deux mains : (gamme, touche de la tonique, main).
# Toutes ces gammes commencent sur une touche blanche.
TRADITION_SEULE = {("majeure", 7, "g"), ("majeure", 2, "g"), ("majeure", 9, "g"),
                   ("majeure", 5, "g"), ("mineure naturelle", 4, "d"),
                   ("mineure naturelle", 11, "d"), ("mineure naturelle", 5, "g"),
                   ("mineure harmonique", 9, "g"), ("mineure harmonique", 5, "g"),
                   ("mineure mélodique", 5, "g")}


def doigtes_gamme(tonique, nom_gamme, droite):
    """Les huit doigts d'une octave en montant, tonique comprise aux deux bouts."""
    d, g = DOIGTES_GAMMES[nom_gamme][tonique.hauteur % 12]
    return [int(c) for c in (d if droite else g)]


def depuis_kelley(motif, droite):
    """
    Un motif de Kelley, ramené à une octave : en haut, la main droite remplace
    le pouce qui passerait par le doigt suivant ; en bas, la main gauche fait
    de même ; au départ, la main droite prend du 2 une tonique notée 4.
    """
    f = [int(c) for c in motif]
    if droite:
        if f[0] == 4:
            f[0] = 2
        if f[-1] == 1:
            f[-1] = f[-2] + 1
    elif f[0] == 1:
        f[0] = f[1] + 1
    return f


def enchaine(a, b, droite, depart=False):
    """
    Deux doigts successifs, en montant. Main droite : le doigt suivant, ou le
    pouce qui passe sous le 3 ou le 4 (sous le 2 aussi, au départ). Main
    gauche : le doigt précédent, ou le 3 ou le 4 qui passe par-dessus le pouce.
    """
    if droite:
        return b == a + 1 or (b == 1 and a in ((2, 3, 4) if depart else (3, 4)))
    return b == a - 1 or (a == 1 and b in (3, 4))


def verifier_gamme(notes, f, droite):
    """Les règles d'un doigté de gamme, sur une octave et sur deux."""
    assert len(f) == len(notes) == 8 and set(f) <= {1, 2, 3, 4, 5}
    for i in range(1, 8):
        assert enchaine(f[i - 1], f[i], droite, depart=i == 1), (notes, f)
    # Le pouce sur les touches blanches seulement.
    assert all(not noire(x) for x, d in zip(notes, f) if d == 1), (notes, f)
    # Le 5 aux seules extrémités : en haut à droite, en bas à gauche.
    assert all(d != 5 or i == (7 if droite else 0) for i, d in enumerate(f)), (notes, f)
    # Sur deux octaves, un seul doigt enchaîne à la tonique du milieu ; le
    # motif d'octave qui en résulte joue 1 2 3 et 1 2 3 4 : deux pouces, un 4.
    if droite:
        milieu = [x for x in range(1, 5) if enchaine(f[-2], x, True) and enchaine(x, f[1], True)]
        assert len(milieu) == 1, (notes, f, milieu)
        motif = milieu + f[1:7]
    else:
        milieu = [x for x in range(1, 5) if enchaine(f[-2], x, False) and enchaine(x, f[1], False)]
        assert len(milieu) == 1, (notes, f, milieu)
        motif = f[1:7] + milieu
    assert not (milieu[0] == 1 and noire(notes[0])), (notes, f)
    assert motif.count(1) == 2 and motif.count(4) == 1, (notes, f, motif)
    return milieu[0]


def toutes_les_gammes():
    """(nom de la gamme, tonique) : les soixante gammes des guides."""
    for _, maj, min_ in TONALITES:
        yield "majeure", note_de(maj, 4)
        for nom in ("mineure naturelle", "mineure harmonique", "mineure mélodique"):
            yield nom, note_de(min_, 4)


def verifier_gammes():
    """
    Chaque doigté suit les règles, et retrouve la table de Kelley, ou l'une de
    ses variantes, sauf aux gammes de TRADITION_SEULE, toutes sur une touche
    blanche, où il garde le doigté traditionnel.
    """
    ecarts = set()
    for nom, t in toutes_les_gammes():
        notes = gamme(t, nom)
        for droite, main in ((True, "d"), (False, "g")):
            f = doigtes_gamme(t, nom, droite)
            verifier_gamme(notes, f, droite)
            k = t.hauteur % 12
            variantes = KELLEY[nom][k][0 if droite else 1].split("|")
            if f not in [depuis_kelley(v, droite) for v in variantes]:
                ecarts.add((nom, k, main))
                assert not noire(t), (nom, t, main)
    assert ecarts == TRADITION_SEULE, ecarts ^ TRADITION_SEULE
    # Quelques doigtés connus de tous.
    do, fa, sib = note_de("C"), note_de("F"), note_de("Bb")
    assert doigtes_gamme(do, "majeure", True) == [1, 2, 3, 1, 2, 3, 4, 5]
    assert doigtes_gamme(do, "majeure", False) == [5, 4, 3, 2, 1, 3, 2, 1]
    assert doigtes_gamme(fa, "majeure", True) == [1, 2, 3, 4, 1, 2, 3, 4]
    assert doigtes_gamme(sib, "majeure", True) == [2, 1, 2, 3, 1, 2, 3, 4]
    # Sur deux octaves, la main droite passe le pouce sur le do du milieu, et
    # garde le 4 sur le si bémol du milieu.
    assert verifier_gamme(gamme(do, "majeure"), doigtes_gamme(do, "majeure", True), True) == 1
    assert verifier_gamme(gamme(sib, "majeure"), doigtes_gamme(sib, "majeure", True), True) == 4


# ---------------------------------------------------------------------------
# Les accords plaqués
# ---------------------------------------------------------------------------
LETTRES = "CDEFGAB"


def degres_entre(a, b):
    """L'écart en degrés (en lettres) de a à b : 2 pour une tierce."""
    return LETTRES.index(b.lettre) + 7 * b.octave - LETTRES.index(a.lettre) - 7 * a.octave


def doigts_accord(notes, droite):
    """
    Les doigts d'un accord plaqué de trois ou quatre sons serrés dans une
    octave, du grave à l'aigu. Trois sons : dans une quinte, un doigt par
    degré, comme en position de cinq doigts ; au-delà, le pouce et le 5 aux
    extrémités, et le doigt du milieu compté depuis le 5, sans passer sous le
    2 : 1 3 5, 1 2 5 quand la quarte est en haut à la main droite ; 5 3 1,
    5 2 1 quand elle est en bas à la main gauche. Quatre sons : 1 2 3 5, ou
    1 2 4 5 quand les deux sons du haut forment une seconde ; à la main
    gauche, 5 3 2 1, ou 5 4 2 1 quand les deux sons du bas en forment une.
    """
    notes = sorted(notes, key=lambda x: (x.hauteur, LETTRES.index(x.lettre)))
    pas = [degres_entre(a, b) for a, b in zip(notes, notes[1:])]
    assert all(p >= 1 for p in pas) and sum(pas) <= 7, notes
    if len(notes) == 3:
        s1, s2 = pas
        if s1 + s2 <= 4:
            return [1, 1 + s1, 1 + s1 + s2] if droite else [5, 5 - s1, 5 - s1 - s2]
        return [1, max(2, 5 - s2), 5] if droite else [5, max(2, 5 - s1), 1]
    assert len(notes) == 4, notes
    if droite:
        return [1, 2, 4, 5] if pas[2] == 1 else [1, 2, 3, 5]
    return [5, 4, 2, 1] if pas[0] == 1 else [5, 3, 2, 1]


def pile_lily(doigts):
    """
    Les doigts d'un accord, empilés au-dessus de lui pour LilyPond, le plus
    aigu en haut, centrés sur l'accord. Une colonne de texte plutôt que des
    doigtés attachés aux notes : sur un accord qui contient une seconde,
    LilyPond rejetait sur le côté le doigt de la note décalée.
    """
    pile = " ".join(r"\finger %d" % d for d in reversed(doigts))
    return (r"-\tweak self-alignment-X #CENTER ^\markup "
            r"\override #'(baseline-skip . 1.45) \center-column { %s }" % pile)


def doigts_basse(basses):
    """
    La basse du style clavier, une note à la fois : la main gauche reste en
    place, le 5 sur la plus grave, un doigt par degré au-dessus, jusqu'à la
    quinte, prise du pouce.
    """
    bas = min(basses, key=lambda x: x.hauteur)
    ecarts = [degres_entre(bas, x) for x in basses]
    assert all(0 <= e <= 4 for e in ecarts), basses
    return [5 - e for e in ecarts]


def verifier_accords():
    n = lambda txt: note_de(txt[:-1], int(txt[-1]))
    do = [n("C4"), n("E4"), n("G4")]
    # Les trois positions de do majeur.
    assert doigts_accord(do, True) == [1, 3, 5] and doigts_accord(do, False) == [5, 3, 1]
    premier = [n("E4"), n("G4"), n("C5")]
    assert doigts_accord(premier, True) == [1, 2, 5] and doigts_accord(premier, False) == [5, 3, 1]
    second = [n("G4"), n("C5"), n("E5")]
    assert doigts_accord(second, True) == [1, 3, 5] and doigts_accord(second, False) == [5, 2, 1]
    # La septième de dominante de do majeur et ses renversements.
    sol7 = [n("G4"), n("B4"), n("D5"), n("F5")]
    assert doigts_accord(sol7, True) == [1, 2, 3, 5] and doigts_accord(sol7, False) == [5, 3, 2, 1]
    assert doigts_accord([n("B4"), n("D5"), n("F5"), n("G5")], True) == [1, 2, 4, 5]
    assert doigts_accord([n("F4"), n("G4"), n("B4"), n("D5")], False) == [5, 4, 2, 1]
    # Dans une quinte, un doigt par degré : fa, sol, si.
    assert doigts_accord([n("F4"), n("G4"), n("B4")], True) == [1, 2, 4]
    # La basse de I–IV–V–I : 5, 2, 1, 5.
    assert doigts_basse([n("C3"), n("F3"), n("G3"), n("C3")]) == [5, 2, 1, 5]


if __name__ == "__main__":
    verifier_gammes()
    verifier_accords()
    print("doigtés : vérifications passées")
