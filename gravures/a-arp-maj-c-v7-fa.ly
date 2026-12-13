\version "2.24.3"
%% Fichier produit par outils/generer_accords.py — ne pas modifier à la main.
#(set-global-staff-size 18)
\paper {
  indent = 0
  ragged-right = ##f
  %% Les trois doivent s'accorder : LilyPond rejette une largeur de ligne qui ne
  %% s'ajuste pas aux marges et revient silencieusement à ses valeurs par défaut
  %% (« margins do not fit with line-width »). D'où la largeur de page explicite.
  paper-width = 81\mm
  line-width = 79\mm
  top-margin = 1\mm
  bottom-margin = 1\mm
  left-margin = 1\mm
  right-margin = 1\mm
  oddHeaderMarkup = ##f
  evenHeaderMarkup = ##f
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  bookTitleMarkup = ##f
  scoreTitleMarkup = ##f
}
\score {
  \new Staff {
    \accidentalStyle forget
    \clef bass
    \key c \major
    \omit Staff.TimeSignature
    \cadenzaOn
    g,4_5 b,_4 d_3 f_2 g_1 b_4 d'_3 f'_2 g'_1 \bar "" \break f'_2^\markup \vspace #1 d'_3 b_4 g_1 f_2 d_3 b,_4 g,1_5
    \bar "|."
  }
  \layout { }
}
