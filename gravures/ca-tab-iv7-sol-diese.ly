\version "2.24.3"
%% Fichier produit par outils/generer_cadences.py — ne pas modifier à la main.
#(set-global-staff-size 13)
\paper {
  indent = 0
  ragged-right = ##f
  paper-width = 168\mm
  line-width = 166\mm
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
  \new PianoStaff <<
    \new Lyrics = "noms"
    \new Lyrics = "positions"
    \new Staff = "haut" { \clef treble \accidentalStyle forget \set Staff.printKeyCancellation = ##f \omit Staff.TimeSignature \cadenzaOn \new Voice = "md" { \hideNotes c''1 c''1 c''1 c''1 \unHideNotes \bar "|" \hideNotes c''1 c''1 c''1 c''1 \unHideNotes \bar "|" \hideNotes c''1 c''1 c''1 c''1 \unHideNotes \bar "||" \key gis \minor <b' dis'' gis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <cis'' e'' gis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <cis'' dis'' fisis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 4 \finger 2 \finger 1 } <b' dis'' gis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } \bar "|"  <dis' gis' b'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <e' gis' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <dis' fisis' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <dis' gis' b'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } \bar "|"  <gis' b' dis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <gis' cis'' e''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <fisis' cis'' dis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 4 \finger 1 } <gis' b' dis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } \bar "|." } }
    \new Staff { \clef bass \accidentalStyle forget \set Staff.printKeyCancellation = ##f \omit Staff.TimeSignature \cadenzaOn \hideNotes c1 c1 c1 c1 \unHideNotes \bar "|" \hideNotes c1 c1 c1 c1 \unHideNotes \bar "|" \hideNotes c1 c1 c1 c1 \unHideNotes \bar "||" \key gis \minor gis,1_5 cis1_2 dis1_1 gis,1_5 \bar "|"  gis,1_5 cis1_2 dis1_1 gis,1_5 \bar "|"  gis,1_5 cis1_2 dis1_1 gis,1_5 \bar "|." }
    \context Lyrics = "noms" \lyricsto "md" { \markup \tiny \italic "sol dièse majeur" _ _ _ _ _ _ _ _ _ _ _ \markup \tiny \italic "sol dièse mineur" _ _ _ _ _ _ _ _ _ _ _ }
    \context Lyrics = "positions" \lyricsto "md" { \markup \tiny \italic "—" _ _ _ _ _ _ _ _ _ _ _ \markup \tiny \italic "octave" _ _ _ \markup \tiny \italic "tierce" _ _ _ \markup \tiny \italic "quinte" _ _ _ }
  >>
  \layout {
    \context {
      \Score
      \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/2)
      \override SpacingSpanner.spacing-increment = #1.0
    }
    \context {
      \Lyrics
      \override LyricText.self-alignment-X = #LEFT
      \override LyricText.extra-spacing-width = #'(+inf.0 . -inf.0)
      \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = #0.2
      \override VerticalAxisGroup.nonstaff-nonstaff-spacing.padding = #0.1
    }
  }
}
