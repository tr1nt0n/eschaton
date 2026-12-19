  %! abjad.LilyPondFile._get_format_pieces()
\version "2.23.81"
  %! abjad.LilyPondFile._get_format_pieces()
\language "english"
  %! abjad.LilyPondFile._get_format_pieces()
\version "2.23.81"
  %! abjad.LilyPondFile._get_format_pieces()
\language "english"
\include "/Users/trintonprater/scores/eschaton/eschaton/build/section-stylesheet.ily"
\include "/Users/trintonprater/abjad/abjad/scm/abjad.ily"
  %! abjad.LilyPondFile._get_format_pieces()
\score
  %! abjad.LilyPondFile._get_format_pieces()
{
    \context Score = "Score"
    <<
        \context TimeSignatureContext = "Global Context"
        {
              %! +SCORE
            \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (6 23 35 40 22 30 30)))
            \time 3/8
            s1 * 3/8
              %! +SCORE
            - \tweak padding #17
              %! +SCORE
            - \tweak transparent ##t
              %! +SCORE
            ^ \markup { S }
            \noBreak
            \time 5/16
            s1 * 5/16
            \noBreak
            \once \override Score.TimeSignature.stencil = ##f
            \time 5/16
            s1 * 5/16
            \break
              %! +SCORE
            \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (6 15 21 24 20 26 20 23 20 24 23)))
            \time 6/16
            s1 * 3/8
            \noBreak
            \time 2/8
            s1 * 1/4
            \noBreak
            \time 5/8
            s1 * 5/8
            \break
              %! +SCORE
            \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (0 18 21 21 19 19 17 22 23 23 22)))
            \time 7/8
            s1 * 7/8
            \break
              %! +SCORE
            \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (0 17 21 20 24 27 16 23 24 22 21)))
            \time 5/16
            s1 * 5/16
            \noBreak
            \once \override Score.TimeSignature.stencil = ##f
            \time 5/16
            s1 * 5/16
            \noBreak
            \time 5/8
            s1 * 5/8
            \pageBreak
        }
        \tag #'group1
        {
            \context StaffGroup = "Staff Group"
            <<
                \tag #'group2
                {
                    \context GrandStaff = "sub group 1"
                    <<
                        \tag #'voice1
                        {
                            \context Staff = "altoflute staff"
                            {
                                \context Voice = "altoflute voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Flute }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Fl. }
                                    r4.
                                    r8.
                                    r8
                                    r8.
                                    r8
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2..
                                    r8.
                                    r8
                                    r8.
                                    r8
                                    r4.
                                    r4
                                }
                            }
                        }
                        \tag #'voice2
                        {
                            \context Staff = "oboe staff"
                            {
                                \context Voice = "oboe voice"
                                {
                                    \times 2/3
                                    {
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Oboe }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Ob. }
                                        r16
                                        [
                                        ef'''8
                                        \p
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 1 1 0)
                                              (1 0 1.5 -1 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 3 5 0)
                                              (5 0 5.5 -3 6 0)
                                              (6 0 6.5 5 7 0)
                                              (7 0 7.5 -5 8 0)
                                         )
                                         #-2
                                                                \tweak edge-height #'(0.7 . 0)
                                        \times 2/3
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        [
                                        ef'''8
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 4 1 0)
                                              (1 0 1.5 -4 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 4 5 0)
                                              (5 0 5.5 -4 6 0)
                                              (6 0 6.5 2 7 0)
                                              (7 0 7.5 -2 8 0)
                                              (8 0 8.5 1 9 0)
                                              (9 0 9.5 -1 10 0)
                                              (10 0 10.5 2 11 0)
                                              (11 0 11.5 -2 12 0)
                                              (12 0 12.5 3 13 0)
                                              (13 0 13.5 -3 14 0)
                                              (14 0 14.5 5 15 0)
                                              (15 0 15.5 -5 16 0)
                                         )
                                         #-2
                                                                \tweak edge-height #'(0.7 . 0)
                                        \times 2/3
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        [
                                        ef'''8
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 4 1 0)
                                              (1 0 1.5 -4 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 4 5 0)
                                              (5 0 5.5 -4 6 0)
                                              (6 0 6.5 2 7 0)
                                              (7 0 7.5 -2 8 0)
                                         )
                                         #-2
                                                                \tweak edge-height #'(0.7 . 0)
                                        \times 2/3
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        ef'''4
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 1 1 0)
                                              (1 0 1.5 -1 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 3 5 0)
                                              (5 0 5.5 -3 6 0)
                                              (6 0 6.5 5 7 0)
                                              (7 0 7.5 -5 8 0)
                                              (8 0 8.5 4 9 0)
                                              (9 0 9.5 -4 10 0)
                                              (10 0 10.5 2 11 0)
                                              (11 0 11.5 -2 12 0)
                                              (12 0 12.5 4 13 0)
                                              (13 0 13.5 -4 14 0)
                                              (14 0 14.5 2 15 0)
                                              (15 0 15.5 -2 16 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \tweak edge-height #'(0.7 . 0)
                                        \times 5/9
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'4.
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        ef'''4
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 1 1 0)
                                              (1 0 1.5 -1 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 3 5 0)
                                              (5 0 5.5 -3 6 0)
                                              (6 0 6.5 5 7 0)
                                              (7 0 7.5 -5 8 0)
                                              (8 0 8.5 4 9 0)
                                              (9 0 9.5 -4 10 0)
                                              (10 0 10.5 2 11 0)
                                              (11 0 11.5 -2 12 0)
                                              (12 0 12.5 4 13 0)
                                              (13 0 13.5 -4 14 0)
                                              (14 0 14.5 2 15 0)
                                              (15 0 15.5 -2 16 0)
                                              (16 0 16.5 1 17 0)
                                              (17 0 17.5 -1 18 0)
                                              (18 0 18.5 2 19 0)
                                              (19 0 19.5 -2 20 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \tweak edge-height #'(0.7 . 0)
                                        \times 5/9
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'4.
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                    }
                                    r16
                                    [
                                    ef'''8
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 3 1 0)
                                          (1 0 1.5 -3 2 0)
                                          (2 0 2.5 5 3 0)
                                          (3 0 3.5 -5 4 0)
                                          (4 0 4.5 4 5 0)
                                          (5 0 5.5 -4 6 0)
                                          (6 0 6.5 2 7 0)
                                          (7 0 7.5 -2 8 0)
                                          (8 0 8.5 4 9 0)
                                          (9 0 9.5 -4 10 0)
                                          (10 0 10.5 2 11 0)
                                          (11 0 11.5 -2 12 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'8
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    r16
                                    [
                                    df'''8
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 1 1 0)
                                          (1 0 1.5 -1 2 0)
                                          (2 0 2.5 2 3 0)
                                          (3 0 3.5 -2 4 0)
                                          (4 0 4.5 3 5 0)
                                          (5 0 5.5 -3 6 0)
                                          (6 0 6.5 5 7 0)
                                          (7 0 7.5 -5 8 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'8
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    \times 2/3
                                    {
                                        r16
                                        [
                                        f'''8
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 4 1 0)
                                              (1 0 1.5 -4 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                         )
                                         #-2
                                                                \tweak edge-height #'(0.7 . 0)
                                        \times 2/3
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        [
                                        cqs'''8
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 4 1 0)
                                              (1 0 1.5 -4 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 1 5 0)
                                              (5 0 5.5 -1 6 0)
                                              (6 0 6.5 2 7 0)
                                              (7 0 7.5 -2 8 0)
                                         )
                                         #-2
                                                                \tweak edge-height #'(0.7 . 0)
                                        \times 2/3
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    r32
                                    [
                                    \slapped
                                    ef'''32
                                    - \tweak padding #12.5
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Slap } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -4
                                    \startTextSpan
                                    r32
                                    \set stemLeftBeamCount = 3
                                    \set stemRightBeamCount = 1
                                    dqs'''32
                                    \set stemLeftBeamCount = 1
                                    \set stemRightBeamCount = 2
                                    r16
                                    \set stemLeftBeamCount = 2
                                    \set stemRightBeamCount = 1
                                    aqf''16
                                    \set stemLeftBeamCount = 1
                                    \set stemRightBeamCount = 2
                                    r16
                                    cqs'''16
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 1 1 0)
                                          (1 0 1.5 -1 2 0)
                                          (2 0 2.5 2 3 0)
                                          (3 0 3.5 -2 4 0)
                                          (4 0 4.5 3 5 0)
                                          (5 0 5.5 -3 6 0)
                                          (6 0 6.5 5 7 0)
                                          (7 0 7.5 -5 8 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'8
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    - \tweak padding #14.5
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { + sustain pitch } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -4
                                    \startTextSpanOne
                                    ~
                                    cqs'''16
                                    \laissezVibrer
                                    [
                                    r16
                                    bqf''8
                                    \laissezVibrer
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 4 1 0)
                                          (1 0 1.5 -4 2 0)
                                          (2 0 2.5 2 3 0)
                                          (3 0 3.5 -2 4 0)
                                          (4 0 4.5 4 5 0)
                                          (5 0 5.5 -4 6 0)
                                          (6 0 6.5 2 7 0)
                                          (7 0 7.5 -2 8 0)
                                          (8 0 8.5 1 9 0)
                                          (9 0 9.5 -1 10 0)
                                          (10 0 10.5 2 11 0)
                                          (11 0 11.5 -2 12 0)
                                          (12 0 12.5 3 13 0)
                                          (13 0 13.5 -3 14 0)
                                          (14 0 14.5 5 15 0)
                                          (15 0 15.5 -5 16 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'8
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    \stopTextSpan
                                    \stopTextSpanOne
                                    ]
                                    \revert-noteheads
                                    \times 2/3
                                    {
                                        r8
                                        d'''4
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 2 1 0)
                                              (1 0 1.5 -2 2 0)
                                              (2 0 2.5 4 3 0)
                                              (3 0 3.5 -4 4 0)
                                              (4 0 4.5 2 5 0)
                                              (5 0 5.5 -2 6 0)
                                              (6 0 6.5 1 7 0)
                                              (7 0 7.5 -1 8 0)
                                              (8 0 8.5 2 9 0)
                                              (9 0 9.5 -2 10 0)
                                              (10 0 10.5 3 11 0)
                                              (11 0 11.5 -3 12 0)
                                              (12 0 12.5 5 13 0)
                                              (13 0 13.5 -5 14 0)
                                              (14 0 14.5 4 15 0)
                                              (15 0 15.5 -4 16 0)
                                         )
                                         #-2
                                                                \tweak edge-height #'(0.7 . 0)
                                        \times 2/3
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'4
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                    }
                                    r16
                                    [
                                    aqf''16
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 2 1 0)
                                          (1 0 1.5 -2 2 0)
                                          (2 0 2.5 4 3 0)
                                          (3 0 3.5 -4 4 0)
                                          (4 0 4.5 2 5 0)
                                          (5 0 5.5 -2 6 0)
                                          (6 0 6.5 1 7 0)
                                          (7 0 7.5 -1 8 0)
                                          (8 0 8.5 2 9 0)
                                          (9 0 9.5 -2 10 0)
                                          (10 0 10.5 3 11 0)
                                          (11 0 11.5 -3 12 0)
                                          (12 0 12.5 5 13 0)
                                          (13 0 13.5 -5 14 0)
                                          (14 0 14.5 4 15 0)
                                          (15 0 15.5 -4 16 0)
                                          (16 0 16.5 2 17 0)
                                          (17 0 17.5 -2 18 0)
                                          (18 0 18.5 4 19 0)
                                          (19 0 19.5 -4 20 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'8
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ~
                                    aqf''16
                                    r16
                                    ]
                                    r32
                                    [
                                    e''16.
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 2 1 0)
                                          (1 0 1.5 -2 2 0)
                                          (2 0 2.5 1 3 0)
                                          (3 0 3.5 -1 4 0)
                                          (4 0 4.5 2 5 0)
                                          (5 0 5.5 -2 6 0)
                                          (6 0 6.5 3 7 0)
                                          (7 0 7.5 -3 8 0)
                                          (8 0 8.5 5 9 0)
                                          (9 0 9.5 -5 10 0)
                                          (10 0 10.5 4 11 0)
                                          (11 0 11.5 -4 12 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'16.
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    \<
                                    r16
                                    a'16
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 2 1 0)
                                          (1 0 1.5 -2 2 0)
                                          (2 0 2.5 4 3 0)
                                          (3 0 3.5 -4 4 0)
                                          (4 0 4.5 2 5 0)
                                          (5 0 5.5 -2 6 0)
                                          (6 0 6.5 1 7 0)
                                          (7 0 7.5 -1 8 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'8.
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ~
                                    a'8
                                    ]
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        [
                                        d'8.
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 5 1 0)
                                              (1 0 1.5 -5 2 0)
                                              (2 0 2.5 4 3 0)
                                              (3 0 3.5 -4 4 0)
                                              (4 0 4.5 2 5 0)
                                              (5 0 5.5 -2 6 0)
                                              (6 0 6.5 4 7 0)
                                              (7 0 7.5 -4 8 0)
                                              (8 0 8.5 2 9 0)
                                              (9 0 9.5 -2 10 0)
                                              (10 0 10.5 1 11 0)
                                              (11 0 11.5 -1 12 0)
                                              (12 0 12.5 2 13 0)
                                              (13 0 13.5 -2 14 0)
                                              (14 0 14.5 3 15 0)
                                              (15 0 15.5 -3 16 0)
                                              (16 0 16.5 5 17 0)
                                              (17 0 17.5 -5 18 0)
                                              (18 0 18.5 4 19 0)
                                              (19 0 19.5 -4 20 0)
                                              (20 0 20.5 2 21 0)
                                              (21 0 21.5 -2 22 0)
                                              (22 0 22.5 4 23 0)
                                              (23 0 23.5 -4 24 0)
                                              (24 0 24.5 2 25 0)
                                              (25 0 25.5 -2 26 0)
                                              (26 0 26.5 1 27 0)
                                              (27 0 27.5 -1 28 0)
                                              (28 0 28.5 2 29 0)
                                              (29 0 29.5 -2 30 0)
                                              (30 0 30.5 3 31 0)
                                              (31 0 31.5 -3 32 0)
                                              (32 0 32.5 5 33 0)
                                              (33 0 33.5 -5 34 0)
                                              (34 0 34.5 4 35 0)
                                              (35 0 35.5 -4 36 0)
                                              (36 0 36.5 2 37 0)
                                              (37 0 37.5 -2 38 0)
                                              (38 0 38.5 4 39 0)
                                              (39 0 39.5 -4 40 0)
                                              (40 0 40.5 2 41 0)
                                              (41 0 41.5 -2 42 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \times 1/1
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8...
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        [
                                        bf8.
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 1 1 0)
                                              (1 0 1.5 -1 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 3 5 0)
                                              (5 0 5.5 -3 6 0)
                                              (6 0 6.5 5 7 0)
                                              (7 0 7.5 -5 8 0)
                                              (8 0 8.5 4 9 0)
                                              (9 0 9.5 -4 10 0)
                                              (10 0 10.5 2 11 0)
                                              (11 0 11.5 -2 12 0)
                                              (12 0 12.5 4 13 0)
                                              (13 0 13.5 -4 14 0)
                                              (14 0 14.5 2 15 0)
                                              (15 0 15.5 -2 16 0)
                                              (16 0 16.5 1 17 0)
                                              (17 0 17.5 -1 18 0)
                                              (18 0 18.5 2 19 0)
                                              (19 0 19.5 -2 20 0)
                                              (20 0 20.5 3 21 0)
                                              (21 0 21.5 -3 22 0)
                                              (22 0 22.5 5 23 0)
                                              (23 0 23.5 -5 24 0)
                                              (24 0 24.5 4 25 0)
                                              (25 0 25.5 -4 26 0)
                                              (26 0 26.5 2 27 0)
                                              (27 0 27.5 -2 28 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \times 1/1
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8...
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r8
                                        dqs'4.
                                        \f
                                    }
                                }
                            }
                        }
                        \tag #'voice3
                        {
                            \context Staff = "bassclarinet staff"
                            {
                                \context Voice = "bassclarinet voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Bass Clarinet }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Bcl. }
                                    r4.
                                    r8.
                                    r8
                                    r8.
                                    r8
                                    r4.
                                    r4
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        \override Dots.staff-position = #2
                                        \half-air
                                        \afterGrace
                                        f2
                                        \p
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        - \tweak padding #6
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { 1/2 air } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -2
                                        \startTextSpan
                                        {
                                            \half-air
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            df16
                                            )
                                        }
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \override Dots.staff-position = #2
                                        \half-air
                                        \afterGrace
                                        f2.
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \half-air
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            df16
                                            )
                                        }
                                        r4
                                    }
                                    \override Dots.staff-position = #2
                                    \half-air
                                    f8
                                    (
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    ~
                                    \half-air
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    f8.
                                    ~
                                    \half-air
                                    f8
                                    ~
                                    \half-air
                                    f8.
                                    ~
                                    \half-air
                                    f8
                                    ~
                                    \half-air
                                    f4.
                                    ~
                                    \half-air
                                    \afterGrace
                                    f4
                                    {
                                        \half-air
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        df16
                                        )
                                        \stopTextSpan
                                    }
                                }
                            }
                        }
                    >>
                }
                \tag #'group3
                {
                    \context GrandStaff = "sub group 2"
                    <<
                        \tag #'voice4
                        {
                            \context Staff = "percussion 1 staff"
                            {
                                \context Voice = "percussion 1 voice"
                                {
                                    \times 2/3
                                    {
                                        \override Accidental.stencil = ##f
                                        \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                        \override Staff.Clef.stencil = #ly:text-interface::print
                                        \override Staff.Clef.text = \bow-clef
                                        \override Glissando.bound-details.left.padding = #0.5
                                        \override Glissando.bound-details.right.padding = #0.5
                                        \override Staff.NoteHead.no-ledgers = ##t
                                        \staff-line-count 3
                                        \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion I }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. I }
                                        \clef "treble"
                                        r16
                                        _ \markup {
                                                                \score {
                                                                    \new Staff \with {
                                                                      \remove "Time_signature_engraver"
                                                                    }
                                                                    {
                                                                        \clef "treble"
                                                                        \override Staff.Stem.stencil = ##f
                                                                        \override Staff.Flag.stencil = ##f
                                                                        \override Staff.Dots.stencil = ##f
                                                                        ef'64
                                                                    }
                                                                    \layout {
                                                                      ragged-right = ##t
                                                                      indent = 0\cm
                                                                    }
                                                                  }
                                                                \fontsize #10
                                                                \override #'(font-name . "ekmelos")
                                                                \raise #-3.75
                                                                {
                                                                    \char ##xeb72
                                                                }
                                                            }
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        _ #(make-dynamic-script
                                            (markup
                                                #:whiteout
                                                #:line (
                                                    #:general-align Y -2 #:normal-text #:larger "“"
                                                    #:hspace -0.1
                                                    #:dynamic "p"
                                                    #:hspace -0.25
                                                    #:general-align Y -2 #:normal-text #:larger "”"
                                                    )
                                                )
                                            )
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        - \tweak padding #7
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { w/ bow, CLT } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -1
                                        \startTextSpan
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''16
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'16
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''16
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'16
                                        ]
                                    }
                                    r16
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    \tweak style #'cross
                                    c'''32
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    \tweak style #'cross
                                    c'32
                                    ]
                                    r16
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    \tweak style #'cross
                                    c'''32
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    \tweak style #'cross
                                    c'32
                                    ]
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        \afterGrace
                                        \tweak style #'cross
                                        c'''2
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            \tweak style #'cross
                                            c'16
                                            )
                                        }
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \override Dots.staff-position = #2
                                        \afterGrace
                                        \tweak style #'cross
                                        c'''2.
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            \tweak style #'cross
                                            c'16
                                            )
                                        }
                                        r4
                                    }
                                    \override Dots.staff-position = #2
                                    \tweak style #'cross
                                    c'''8
                                    (
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    ~
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    \tweak style #'cross
                                    c'''8.
                                    ~
                                    \tweak style #'cross
                                    c'''8
                                    ~
                                    \tweak style #'cross
                                    c'''8.
                                    ~
                                    \tweak style #'cross
                                    c'''8
                                    ~
                                    \tweak style #'cross
                                    c'''4.
                                    ~
                                    \afterGrace
                                    \tweak style #'cross
                                    c'''4
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        \tweak style #'cross
                                        c'16
                                        )
                                        \stopTextSpan
                                    }
                                }
                            }
                        }
                        \tag #'voice5
                        {
                            \context Staff = "percussion 2 staff"
                            {
                                \context Voice = "percussion 2 voice"
                                {
                                    \override Accidental.stencil = ##f
                                    \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                    \override Staff.Clef.stencil = #ly:text-interface::print
                                    \override Staff.Clef.text = \bow-clef
                                    \override Glissando.bound-details.left.padding = #0.5
                                    \override Glissando.bound-details.right.padding = #0.5
                                    \override Staff.NoteHead.no-ledgers = ##t
                                    \staff-line-count 3
                                    \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion II }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. II }
                                    \clef "treble"
                                    r32
                                    _ \markup {
                                                            \score {
                                                                \new Staff \with {
                                                                  \remove "Time_signature_engraver"
                                                                }
                                                                {
                                                                    \clef "treble"
                                                                    \override Staff.Stem.stencil = ##f
                                                                    \override Staff.Flag.stencil = ##f
                                                                    \override Staff.Dots.stencil = ##f
                                                                    ef'''64
                                                                }
                                                                \layout {
                                                                  ragged-right = ##t
                                                                  indent = 0\cm
                                                                }
                                                              }
                                                            \fontsize #10
                                                            \override #'(font-name . "ekmelos")
                                                            \raise #3.5
                                                            {
                                                                \char ##xeb72
                                                            }
                                                        }
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    \tweak style #'cross
                                    c'''64
                                    _ #(make-dynamic-script
                                        (markup
                                            #:whiteout
                                            #:line (
                                                #:general-align Y -2 #:normal-text #:larger "“"
                                                #:hspace -0.1
                                                #:dynamic "p"
                                                #:hspace -0.25
                                                #:general-align Y -2 #:normal-text #:larger "”"
                                                )
                                            )
                                        )
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    - \tweak padding #7
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { w/ bow, CLT } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -1
                                    \startTextSpan
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    \tweak style #'cross
                                    c'64
                                    ]
                                    r32
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    \tweak style #'cross
                                    c'''64
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    \tweak style #'cross
                                    c'64
                                    ]
                                    r32
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    \tweak style #'cross
                                    c'''64
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    \tweak style #'cross
                                    c'64
                                    ]
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        \tweak style #'cross
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \tweak style #'cross
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'cross
                                        c'32
                                        ]
                                    }
                                    r32
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    \tweak style #'cross
                                    c'''64
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    \tweak style #'cross
                                    c'64
                                    ]
                                    r32
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    \tweak style #'cross
                                    c'''64
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak style #'cross
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Staff.Stem.stemlet-length
                                    \tweak style #'cross
                                    c'64
                                    ]
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        \afterGrace
                                        \tweak style #'cross
                                        c'''2
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            \tweak style #'cross
                                            c'16
                                            )
                                        }
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \override Dots.staff-position = #2
                                        \afterGrace
                                        \tweak style #'cross
                                        c'''2.
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            \tweak style #'cross
                                            c'16
                                            )
                                        }
                                        r4
                                    }
                                    \override Dots.staff-position = #2
                                    \tweak style #'cross
                                    c'''8
                                    (
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    ~
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    \tweak style #'cross
                                    c'''8.
                                    ~
                                    \tweak style #'cross
                                    c'''8
                                    ~
                                    \tweak style #'cross
                                    c'''8.
                                    ~
                                    \tweak style #'cross
                                    c'''8
                                    ~
                                    \tweak style #'cross
                                    c'''4.
                                    ~
                                    \afterGrace
                                    \tweak style #'cross
                                    c'''4
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        \tweak style #'cross
                                        c'16
                                        )
                                        \stopTextSpan
                                    }
                                }
                            }
                        }
                    >>
                }
                \tag #'voice6
                {
                    \context Staff = "guitar staff"
                    {
                        \context Voice = "guitar voice"
                        {
                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Guitar }
                              %! +SCORE
                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Guit. }
                            r4.
                            r8.
                            r8
                            r8.
                            r8
                            r4.
                            r4
                            \times 4/5
                            {
                                r32
                                [
                                <
                                    \tweak style #'harmonic
                                    ef''
                                    \tweak style #'harmonic
                                    a''
                                    \tweak style #'harmonic
                                    b''
                                    \tweak style #'harmonic
                                    ef'''
                                >32
                                - \accent
                                \pp
                                r32
                                <
                                    \tweak style #'harmonic
                                    ef''
                                    \tweak style #'harmonic
                                    a''
                                    \tweak style #'harmonic
                                    b''
                                    \tweak style #'harmonic
                                    ef'''
                                >32
                                - \accent
                                \set stemLeftBeamCount = 3
                                \set stemRightBeamCount = 1
                                r32
                            }
                            \set stemLeftBeamCount = 1
                            \set stemRightBeamCount = 3
                            r32.
                            <d' g' b' e''>32.
                            - \accent
                            - \open
                            \set stemLeftBeamCount = 3
                            \set stemRightBeamCount = 1
                            r32
                            \set stemLeftBeamCount = 1
                            \set stemRightBeamCount = 4
                            r64
                            <
                                \tweak style #'harmonic
                                ef''
                                \tweak style #'harmonic
                                a''
                                \tweak style #'harmonic
                                b''
                                \tweak style #'harmonic
                                ef'''
                            >32.
                            - \accent
                            r16
                            ]
                            r4
                            r4.
                            r8
                            [
                            r16
                            <
                                \tweak style #'harmonic
                                ef''
                                \tweak style #'harmonic
                                a''
                                \tweak style #'harmonic
                                b''
                                \tweak style #'harmonic
                                ef'''
                            >16
                            - \accent
                            ]
                            r16
                            [
                            <
                                \tweak style #'harmonic
                                ef''
                                \tweak style #'harmonic
                                a''
                                \tweak style #'harmonic
                                b''
                                \tweak style #'harmonic
                                ef'''
                            >16
                            - \accent
                            r8
                            ]
                            r8.
                            r8
                            \override Dots.staff-position = #2
                            <
                                \tweak style #'harmonic
                                ef''
                                \tweak style #'harmonic
                                a''
                                \tweak style #'harmonic
                                b''
                                \tweak style #'harmonic
                                ef'''
                            >8.
                            :64
                            (
                              %! abjad.glissando(7)
                            - \abjad-zero-padding-glissando
                              %! abjad.glissando(7)
                            \glissando
                            - \tweak padding #12.5
                            - \abjad-solid-line-with-arrow
                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { MST } \hspace #0.5 }
                            - \tweak bound-details.right.text \markup \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { MSP }
                            \startTextSpanOne
                            - \tweak padding #9.5
                            - \abjad-dashed-line-with-hook
                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Rasg. } \hspace #0.5 }
                            - \tweak bound-details.right.padding -2
                            \startTextSpanTwo
                            ~
                              %! abjad.glissando(1)
                            \hide NoteHead
                              %! abjad.glissando(1)
                            \override Accidental.stencil = ##f
                              %! abjad.glissando(1)
                            \override NoteColumn.glissando-skip = ##t
                              %! abjad.glissando(1)
                            \override NoteHead.no-ledgers = ##t
                            <
                                \tweak style #'harmonic
                                ef''
                                \tweak style #'harmonic
                                a''
                                \tweak style #'harmonic
                                b''
                                \tweak style #'harmonic
                                ef'''
                            >8
                            :64
                            ~
                            <
                                \tweak style #'harmonic-mixed
                                ef''
                                \tweak style #'harmonic-mixed
                                a''
                                \tweak style #'harmonic-mixed
                                b''
                                \tweak style #'harmonic-mixed
                                ef'''
                            >4.
                            :32
                            ~
                            \afterGrace
                            <
                                \tweak style #'harmonic-mixed
                                ef''
                                \tweak style #'harmonic-mixed
                                a''
                                \tweak style #'harmonic-mixed
                                b''
                                \tweak style #'harmonic-mixed
                                ef'''
                            >4
                            :32
                            {
                                \revert Dots.staff-position
                                \once \override Flag.stroke-style = #"grace"
                                  %! abjad.glissando(6)
                                \revert Accidental.stencil
                                  %! abjad.glissando(6)
                                \revert NoteColumn.glissando-skip
                                  %! abjad.glissando(6)
                                \revert NoteHead.no-ledgers
                                  %! abjad.glissando(6)
                                \undo \hide NoteHead
                                <d' g' b' e''>16
                                :128
                                - \open
                                )
                                \stopTextSpanOne
                                \stopTextSpanTwo
                            }
                        }
                    }
                }
                \tag #'voice7
                {
                    \context Staff = "harp staff"
                    {
                        \context Voice = "harp voice"
                        {
                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Harp }
                              %! +SCORE
                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Hp. }
                            r4.
                            r8.
                            r8
                            r8.
                            r8
                            r4.
                            r4
                            \times 4/6
                            {
                                \once \override Staff.Clef.X-extent = ##f
                                \once \override Staff.Clef.extra-offset = #'(-3 . 0)
                                \clef "treble"
                                r32
                                [
                                \ottava 1
                                <
                                    \tweak style #'cross
                                    a'''
                                    \tweak style #'cross
                                    b'''
                                    \tweak style #'cross
                                    ef''''
                                >32
                                - \accent
                                - \stopped
                                \pp
                                r32
                                <
                                    \tweak style #'cross
                                    a'''
                                    \tweak style #'cross
                                    b'''
                                    \tweak style #'cross
                                    ef''''
                                >32
                                - \accent
                                - \stopped
                                r32
                                \set stemLeftBeamCount = 3
                                \set stemRightBeamCount = 1
                                <a''' b''' ef''''>32
                                - \accent
                            }
                            \tweak text #tuplet-number::calc-fraction-text
                            \times 6/5
                            {
                                \set stemLeftBeamCount = 1
                                \set stemRightBeamCount = 3
                                r32
                                <
                                    \tweak style #'cross
                                    a'''
                                    \tweak style #'cross
                                    b'''
                                    \tweak style #'cross
                                    ef''''
                                >32
                                - \accent
                                - \stopped
                                r32
                                <
                                    \tweak style #'cross
                                    a'''
                                    \tweak style #'cross
                                    b'''
                                    \tweak style #'cross
                                    ef''''
                                >32
                                - \accent
                                - \stopped
                                \set stemLeftBeamCount = 3
                                \set stemRightBeamCount = 1
                                r32
                            }
                            r16
                            ]
                            r4
                            r2
                            \tweak text #tuplet-number::calc-fraction-text
                            \times 8/7
                            {
                                r32
                                [
                                <
                                    \tweak style #'cross
                                    a'''
                                    \tweak style #'cross
                                    b'''
                                    \tweak style #'cross
                                    ef''''
                                >32
                                - \accent
                                - \stopped
                                r16
                                <
                                    \tweak style #'cross
                                    a'''
                                    \tweak style #'cross
                                    b'''
                                    \tweak style #'cross
                                    ef''''
                                >32
                                - \accent
                                - \stopped
                                r16
                                ]
                            }
                            r8
                            r8.
                            r8
                            \override Dots.staff-position = #2
                            <
                                \tweak style #'cross
                                a'''
                                \tweak style #'cross
                                b'''
                                \tweak style #'cross
                                ef''''
                            >8.
                            :64
                            - \stopped
                              %! abjad.glissando(7)
                            - \abjad-zero-padding-glissando
                              %! abjad.glissando(7)
                            \glissando
                            - \tweak padding #13.5
                            - \abjad-dashed-line-with-hook
                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Bisbig. } \hspace #0.5 }
                            - \tweak bound-details.right.padding -2
                            \startTextSpanTwo
                            - \tweak padding #16.5
                            - \abjad-solid-line-with-arrow
                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Near the soundboard } \hspace #0.5 }
                            - \tweak bound-details.right.text \markup \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Near the neck }
                            \startTextSpanOne
                            _ (
                            ~
                              %! abjad.glissando(1)
                            \hide NoteHead
                              %! abjad.glissando(1)
                            \override Accidental.stencil = ##f
                              %! abjad.glissando(1)
                            \override NoteColumn.glissando-skip = ##t
                              %! abjad.glissando(1)
                            \override NoteHead.no-ledgers = ##t
                            <
                                \tweak style #'cross
                                a'''
                                \tweak style #'cross
                                b'''
                                \tweak style #'cross
                                ef''''
                            >8
                            :64
                            ~
                            <
                                \tweak style #'cross
                                a'''
                                \tweak style #'cross
                                b'''
                                \tweak style #'cross
                                ef''''
                            >4.
                            :32
                            ~
                            \afterGrace
                            <
                                \tweak style #'cross
                                a'''
                                \tweak style #'cross
                                b'''
                                \tweak style #'cross
                                ef''''
                            >4
                            :32
                            {
                                \revert Dots.staff-position
                                \once \override Flag.stroke-style = #"grace"
                                  %! abjad.glissando(6)
                                \revert Accidental.stencil
                                  %! abjad.glissando(6)
                                \revert NoteColumn.glissando-skip
                                  %! abjad.glissando(6)
                                \revert NoteHead.no-ledgers
                                  %! abjad.glissando(6)
                                \undo \hide NoteHead
                                <a''' b''' ef''''>16
                                :128
                                )
                                \stopTextSpanOne
                                \stopTextSpanTwo
                                \ottava 0
                            }
                        }
                    }
                }
                \tag #'group4
                {
                    \context GrandStaff = "sub group 3"
                    <<
                        \tag #'voice8
                        {
                            \context Staff = "piano 1 staff"
                            {
                                \context Voice = "piano 1 voice"
                                {
                                    \set GrandStaff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Piano }
                                      %! +SCORE
                                    \set GrandStaff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Pno. }
                                    r4.
                                    r8.
                                    r8
                                    r8.
                                    r8
                                    r4.
                                    r4
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 8/7
                                    {
                                        r64
                                        [
                                        \ottava 2
                                        <
                                            \tweak style #'cross
                                            as''''
                                            \tweak style #'cross
                                            b''''
                                            \tweak style #'cross
                                            c'''''
                                        >64
                                        - \accent
                                        - \stopped
                                        \pp
                                        r32
                                        <
                                            \tweak style #'cross
                                            as''''
                                            \tweak style #'cross
                                            b''''
                                            \tweak style #'cross
                                            c'''''
                                        >64
                                        - \accent
                                        - \stopped
                                        \set stemLeftBeamCount = 3
                                        \set stemRightBeamCount = 1
                                        r32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/7
                                    {
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 3
                                        r32
                                        <as'''' b'''' c'''''>32
                                        - \accent
                                        r16
                                        <
                                            \tweak style #'cross
                                            as''''
                                            \tweak style #'cross
                                            b''''
                                            \tweak style #'cross
                                            c'''''
                                        >32
                                        - \accent
                                        - \stopped
                                        \set stemLeftBeamCount = 2
                                        \set stemRightBeamCount = 1
                                        r16
                                    }
                                    r16
                                    ]
                                    r4
                                    r2
                                    \times 4/5
                                    {
                                        r16
                                        [
                                        <
                                            \tweak style #'cross
                                            as''''
                                            \tweak style #'cross
                                            b''''
                                            \tweak style #'cross
                                            c'''''
                                        >16
                                        - \accent
                                        - \stopped
                                        r16
                                        <
                                            \tweak style #'cross
                                            as''''
                                            \tweak style #'cross
                                            b''''
                                            \tweak style #'cross
                                            c'''''
                                        >16
                                        - \accent
                                        - \stopped
                                        r16
                                        ]
                                    }
                                    r8
                                    r8.
                                    r8
                                    \override Dots.staff-position = #2
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >8.
                                    :64
                                    - \stopped
                                    \arpeggio
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    \sustainOn
                                    _ (
                                    ~
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >8
                                    :64
                                    ~
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >4.
                                    :32
                                    ~
                                    \afterGrace
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >4
                                    :32
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        <a''! bf''! b''!>16
                                        :128
                                        \arpeggio
                                        )
                                        \sustainOff
                                        \ottava 0
                                    }
                                }
                            }
                        }
                        \tag #'voice9
                        {
                            \context Staff = "piano 2 staff"
                            {
                                \context Voice = "piano 2 voice"
                                {
                                    r4.
                                    r8.
                                    r8
                                    r8.
                                    r8
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2..
                                    r8.
                                    r8
                                    r8.
                                    r8
                                    r4.
                                    r4
                                }
                            }
                        }
                    >>
                }
                \tag #'group5
                {
                    \context GrandStaff = "sub group 4"
                    <<
                        \tag #'voice10
                        {
                            \context Staff = "violin staff"
                            {
                                \context Voice = "violin voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Violin }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vn. }
                                    r32
                                    [
                                    ef'''16.
                                    \p
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 5 1 0)
                                          (1 0 1.5 -5 2 0)
                                          (2 0 2.5 4 3 0)
                                          (3 0 3.5 -4 4 0)
                                          (4 0 4.5 2 5 0)
                                          (5 0 5.5 -2 6 0)
                                          (6 0 6.5 4 7 0)
                                          (7 0 7.5 -4 8 0)
                                          (8 0 8.5 2 9 0)
                                          (9 0 9.5 -2 10 0)
                                          (10 0 10.5 1 11 0)
                                          (11 0 11.5 -1 12 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'16.
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    r32
                                    [
                                    ef'''16.
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 2 1 0)
                                          (1 0 1.5 -2 2 0)
                                          (2 0 2.5 3 3 0)
                                          (3 0 3.5 -3 4 0)
                                          (4 0 4.5 5 5 0)
                                          (5 0 5.5 -5 6 0)
                                          (6 0 6.5 4 7 0)
                                          (7 0 7.5 -4 8 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'16.
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    r32
                                    [
                                    ef'''16.
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 2 1 0)
                                          (1 0 1.5 -2 2 0)
                                          (2 0 2.5 4 3 0)
                                          (3 0 3.5 -4 4 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'16.
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        [
                                        ef'''8.
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 2 1 0)
                                              (1 0 1.5 -2 2 0)
                                              (2 0 2.5 1 3 0)
                                              (3 0 3.5 -1 4 0)
                                              (4 0 4.5 2 5 0)
                                              (5 0 5.5 -2 6 0)
                                              (6 0 6.5 3 7 0)
                                              (7 0 7.5 -3 8 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \times 1/1
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8...
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        [
                                        ef'''8.
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 5 1 0)
                                              (1 0 1.5 -5 2 0)
                                              (2 0 2.5 4 3 0)
                                              (3 0 3.5 -4 4 0)
                                              (4 0 4.5 2 5 0)
                                              (5 0 5.5 -2 6 0)
                                              (6 0 6.5 4 7 0)
                                              (7 0 7.5 -4 8 0)
                                              (8 0 8.5 2 9 0)
                                              (9 0 9.5 -2 10 0)
                                              (10 0 10.5 1 11 0)
                                              (11 0 11.5 -1 12 0)
                                              (12 0 12.5 2 13 0)
                                              (13 0 13.5 -2 14 0)
                                              (14 0 14.5 3 15 0)
                                              (15 0 15.5 -3 16 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \times 1/1
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8...
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        [
                                        eqf'''8.
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 5 1 0)
                                              (1 0 1.5 -5 2 0)
                                              (2 0 2.5 4 3 0)
                                              (3 0 3.5 -4 4 0)
                                              (4 0 4.5 2 5 0)
                                              (5 0 5.5 -2 6 0)
                                              (6 0 6.5 4 7 0)
                                              (7 0 7.5 -4 8 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \times 3/4
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8.
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        [
                                        d'''8.
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 2 1 0)
                                              (1 0 1.5 -2 2 0)
                                              (2 0 2.5 1 3 0)
                                              (3 0 3.5 -1 4 0)
                                              (4 0 4.5 2 5 0)
                                              (5 0 5.5 -2 6 0)
                                              (6 0 6.5 3 7 0)
                                              (7 0 7.5 -3 8 0)
                                              (8 0 8.5 5 9 0)
                                              (9 0 9.5 -5 10 0)
                                              (10 0 10.5 4 11 0)
                                              (11 0 11.5 -4 12 0)
                                              (12 0 12.5 2 13 0)
                                              (13 0 13.5 -2 14 0)
                                              (14 0 14.5 4 15 0)
                                              (15 0 15.5 -4 16 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \times 3/4
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8.
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    r32
                                    [
                                    ef'''16.
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 5 1 0)
                                          (1 0 1.5 -5 2 0)
                                          (2 0 2.5 4 3 0)
                                          (3 0 3.5 -4 4 0)
                                          (4 0 4.5 2 5 0)
                                          (5 0 5.5 -2 6 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'16.
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    r32
                                    [
                                    df'''16.
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 4 1 0)
                                          (1 0 1.5 -4 2 0)
                                          (2 0 2.5 2 3 0)
                                          (3 0 3.5 -2 4 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'16.
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    r32
                                    [
                                    \big-half-harmonic
                                    f'''32
                                    - \accent
                                    - \tweak padding #9
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Pizz. } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -4.5
                                    \startTextSpan
                                    r32
                                    \big-half-harmonic
                                    \set stemLeftBeamCount = 3
                                    \set stemRightBeamCount = 1
                                    cqs'''32
                                    - \accent
                                    \set stemLeftBeamCount = 1
                                    \set stemRightBeamCount = 2
                                    r16
                                    \big-half-harmonic
                                    \set stemLeftBeamCount = 2
                                    \set stemRightBeamCount = 1
                                    ef'''16
                                    - \accent
                                    \set stemLeftBeamCount = 1
                                    \set stemRightBeamCount = 2
                                    r16.
                                    \big-half-harmonic
                                    dqs'''32
                                    - \accent
                                    ]
                                    ~
                                    \big-half-harmonic
                                    dqs'''16
                                    [
                                    \set stemLeftBeamCount = 2
                                    \set stemRightBeamCount = 1
                                    r16
                                    \set stemLeftBeamCount = 1
                                    \set stemRightBeamCount = 3
                                    r32
                                    \big-half-harmonic
                                    aqf''16.
                                    - \accent
                                    \stopTextSpan
                                    ]
                                    \times 2/3
                                    {
                                        r8
                                        cqs''4
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 2 1 0)
                                              (1 0 1.5 -2 2 0)
                                              (2 0 2.5 1 3 0)
                                              (3 0 3.5 -1 4 0)
                                              (4 0 4.5 2 5 0)
                                              (5 0 5.5 -2 6 0)
                                              (6 0 6.5 3 7 0)
                                              (7 0 7.5 -3 8 0)
                                              (8 0 8.5 5 9 0)
                                              (9 0 9.5 -5 10 0)
                                              (10 0 10.5 4 11 0)
                                              (11 0 11.5 -4 12 0)
                                              (12 0 12.5 2 13 0)
                                              (13 0 13.5 -2 14 0)
                                              (14 0 14.5 4 15 0)
                                              (15 0 15.5 -4 16 0)
                                              (16 0 16.5 2 17 0)
                                              (17 0 17.5 -2 18 0)
                                              (18 0 18.5 1 19 0)
                                              (19 0 19.5 -1 20 0)
                                              (20 0 20.5 2 21 0)
                                              (21 0 21.5 -2 22 0)
                                              (22 0 22.5 3 23 0)
                                              (23 0 23.5 -3 24 0)
                                         )
                                         #-2
                                                                \tweak edge-height #'(0.7 . 0)
                                        \times 2/3
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'4
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                    }
                                    r16
                                    [
                                    bqf'16
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 5 1 0)
                                          (1 0 1.5 -5 2 0)
                                          (2 0 2.5 4 3 0)
                                          (3 0 3.5 -4 4 0)
                                          (4 0 4.5 2 5 0)
                                          (5 0 5.5 -2 6 0)
                                          (6 0 6.5 4 7 0)
                                          (7 0 7.5 -4 8 0)
                                          (8 0 8.5 2 9 0)
                                          (9 0 9.5 -2 10 0)
                                          (10 0 10.5 1 11 0)
                                          (11 0 11.5 -1 12 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'8
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ~
                                    bqf'16
                                    r16
                                    d''8
                                    ^ \markup {
                                                    \hspace #-2.2
                                                    \score {
                                                        \new Staff \with {
                                                          \remove "Time_signature_engraver"
                                                        }
                                                        {
                                                            \clef "percussion"
                                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                                            \override Staff.Clef.text = \vibrato-clef
                                                            \override Staff.Clef.X-extent = ##f
                                                            \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                            \override Staff.StaffSymbol.line-count = #3
                                                            \override Staff.NoteHead.transparent = ##t
                                                            \override Staff.Stem.stencil = ##f
                                                            \override Staff.Flag.stencil = ##f
                                                            \override Staff.Dots.stencil = ##f
                                                            \override Staff.TupletBracket.stencil = ##f
                                                            \override Staff.TupletNumber.stencil = ##f
                                                            \fancy-gliss
                                       #'(
                                          (0 0 0.5 2 1 0)
                                          (1 0 1.5 -2 2 0)
                                          (2 0 2.5 3 3 0)
                                          (3 0 3.5 -3 4 0)
                                          (4 0 4.5 5 5 0)
                                          (5 0 5.5 -5 6 0)
                                          (6 0 6.5 4 7 0)
                                          (7 0 7.5 -4 8 0)
                                          (8 0 8.5 2 9 0)
                                          (9 0 9.5 -2 10 0)
                                          (10 0 10.5 4 11 0)
                                          (11 0 11.5 -4 12 0)
                                          (12 0 12.5 2 13 0)
                                          (13 0 13.5 -2 14 0)
                                          (14 0 14.5 1 15 0)
                                          (15 0 15.5 -1 16 0)
                                          (16 0 16.5 2 17 0)
                                          (17 0 17.5 -2 18 0)
                                          (18 0 18.5 3 19 0)
                                          (19 0 19.5 -3 20 0)
                                          (20 0 20.5 5 21 0)
                                          (21 0 21.5 -5 22 0)
                                          (22 0 22.5 4 23 0)
                                          (23 0 23.5 -4 24 0)
                                     )
                                     #-2
                                                            \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \once \override Dots.staff-position = #2
                                        \afterGrace
                                        c'8
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \once \override Accidental.stencil = ##f
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.transparent = ##t
                                            \hide NoteHead
                                            \override Accidental.stencil = ##f
                                            \override NoteColumn.glissando-skip = ##t
                                            \override NoteHead.no-ledgers = ##t
                                            \revert Accidental.stencil
                                            \revert NoteColumn.glissando-skip
                                            \revert NoteHead.no-ledgers
                                            \undo \hide NoteHead
                                            c'16
                                        }
                                    }
                                                        }
                                                        \layout {
                                                          ragged-right = ##t
                                                          indent = 0\cm
                                                        }
                                                      }
                                                    }
                                    ]
                                    \<
                                    \times 2/3
                                    {
                                        r8
                                        aqf'4
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 2 1 0)
                                              (1 0 1.5 -2 2 0)
                                              (2 0 2.5 4 3 0)
                                              (3 0 3.5 -4 4 0)
                                              (4 0 4.5 2 5 0)
                                              (5 0 5.5 -2 6 0)
                                              (6 0 6.5 1 7 0)
                                              (7 0 7.5 -1 8 0)
                                              (8 0 8.5 2 9 0)
                                              (9 0 9.5 -2 10 0)
                                              (10 0 10.5 3 11 0)
                                              (11 0 11.5 -3 12 0)
                                              (12 0 12.5 5 13 0)
                                              (13 0 13.5 -5 14 0)
                                              (14 0 14.5 4 15 0)
                                              (15 0 15.5 -4 16 0)
                                              (16 0 16.5 2 17 0)
                                              (17 0 17.5 -2 18 0)
                                              (18 0 18.5 4 19 0)
                                              (19 0 19.5 -4 20 0)
                                              (20 0 20.5 2 21 0)
                                              (21 0 21.5 -2 22 0)
                                              (22 0 22.5 1 23 0)
                                              (23 0 23.5 -1 24 0)
                                              (24 0 24.5 2 25 0)
                                              (25 0 25.5 -2 26 0)
                                              (26 0 26.5 3 27 0)
                                              (27 0 27.5 -3 28 0)
                                              (28 0 28.5 5 29 0)
                                              (29 0 29.5 -5 30 0)
                                         )
                                         #-2
                                                                \tweak edge-height #'(0.7 . 0)
                                        \times 2/3
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'4
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        [
                                        e'8.
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 4 1 0)
                                              (1 0 1.5 -4 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 4 5 0)
                                              (5 0 5.5 -4 6 0)
                                              (6 0 6.5 2 7 0)
                                              (7 0 7.5 -2 8 0)
                                              (8 0 8.5 1 9 0)
                                              (9 0 9.5 -1 10 0)
                                              (10 0 10.5 2 11 0)
                                              (11 0 11.5 -2 12 0)
                                              (12 0 12.5 3 13 0)
                                              (13 0 13.5 -3 14 0)
                                              (14 0 14.5 5 15 0)
                                              (15 0 15.5 -5 16 0)
                                              (16 0 16.5 4 17 0)
                                              (17 0 17.5 -4 18 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \times 1/1
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8...
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        [
                                        a8.
                                        ^ \markup {
                                                        \hspace #-2.2
                                                        \score {
                                                            \new Staff \with {
                                                              \remove "Time_signature_engraver"
                                                            }
                                                            {
                                                                \clef "percussion"
                                                                \override Staff.Clef.stencil = #ly:text-interface::print
                                                                \override Staff.Clef.text = \vibrato-clef
                                                                \override Staff.Clef.X-extent = ##f
                                                                \override Staff.StaffSymbol.line-positions = #'(4.75 0 -4.75)
                                                                \override Staff.StaffSymbol.line-count = #3
                                                                \override Staff.NoteHead.transparent = ##t
                                                                \override Staff.Stem.stencil = ##f
                                                                \override Staff.Flag.stencil = ##f
                                                                \override Staff.Dots.stencil = ##f
                                                                \override Staff.TupletBracket.stencil = ##f
                                                                \override Staff.TupletNumber.stencil = ##f
                                                                \fancy-gliss
                                           #'(
                                              (0 0 0.5 4 1 0)
                                              (1 0 1.5 -4 2 0)
                                              (2 0 2.5 2 3 0)
                                              (3 0 3.5 -2 4 0)
                                              (4 0 4.5 1 5 0)
                                              (5 0 5.5 -1 6 0)
                                              (6 0 6.5 2 7 0)
                                              (7 0 7.5 -2 8 0)
                                              (8 0 8.5 3 9 0)
                                              (9 0 9.5 -3 10 0)
                                              (10 0 10.5 5 11 0)
                                              (11 0 11.5 -5 12 0)
                                              (12 0 12.5 4 13 0)
                                              (13 0 13.5 -4 14 0)
                                              (14 0 14.5 2 15 0)
                                              (15 0 15.5 -2 16 0)
                                              (16 0 16.5 4 17 0)
                                              (17 0 17.5 -4 18 0)
                                              (18 0 18.5 2 19 0)
                                              (19 0 19.5 -2 20 0)
                                              (20 0 20.5 1 21 0)
                                              (21 0 21.5 -1 22 0)
                                              (22 0 22.5 2 23 0)
                                              (23 0 23.5 -2 24 0)
                                              (24 0 24.5 3 25 0)
                                              (25 0 25.5 -3 26 0)
                                              (26 0 26.5 5 27 0)
                                              (27 0 27.5 -5 28 0)
                                         )
                                         #-2
                                                                \tweak text #tuplet-number::calc-fraction-text
                                        \times 1/1
                                        {
                                            \once \override Dots.staff-position = #2
                                            \afterGrace
                                            c'8...
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                \hide NoteHead
                                                \override Accidental.stencil = ##f
                                                \override NoteColumn.glissando-skip = ##t
                                                \override NoteHead.no-ledgers = ##t
                                                \revert Accidental.stencil
                                                \revert NoteColumn.glissando-skip
                                                \revert NoteHead.no-ledgers
                                                \undo \hide NoteHead
                                                c'16
                                            }
                                        }
                                                            }
                                                            \layout {
                                                              ragged-right = ##t
                                                              indent = 0\cm
                                                            }
                                                          }
                                                        }
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r8
                                        d'4.
                                        - \open
                                        \f
                                    }
                                }
                            }
                        }
                        \tag #'voice11
                        {
                            \context Staff = "viola staff"
                            {
                                \context Voice = "viola voice"
                                {
                                    \times 2/3
                                    {
                                        \override Accidental.stencil = ##f
                                        \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                        \override Staff.Clef.stencil = #ly:text-interface::print
                                        \override Staff.Clef.text = \bow-clef
                                        \override Glissando.bound-details.left.padding = #0.5
                                        \override Glissando.bound-details.right.padding = #0.5
                                        \override Staff.NoteHead.no-ledgers = ##t
                                        \staff-line-count 3
                                        \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Viola }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vla. }
                                        \clef "treble"
                                        r16
                                        - \tweak padding #6.5
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { CLT on the side of the bridge } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -2
                                        \startTextSpan
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        _ #(make-dynamic-script
                                            (markup
                                                #:whiteout
                                                #:line (
                                                    #:general-align Y -2 #:normal-text #:larger "“"
                                                    #:hspace -0.1
                                                    #:dynamic "mf"
                                                    #:hspace -0.2
                                                    #:general-align Y -2 #:normal-text #:larger "”"
                                                    )
                                                )
                                            )
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''16
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'16
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''16
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'16
                                        ]
                                    }
                                    r16
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''32
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    c'32
                                    ]
                                    r16
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''32
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    c'32
                                    ]
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        \stopTextSpan
                                        ]
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Accidental.stencil
                                        \revert Staff.Clef.stencil
                                        \revert Glissando.bound-details.left.padding
                                        \revert Glissando.bound-details.right.padding
                                        \revert Staff.NoteHead.no-ledgers
                                        \revert Staff.StaffSymbol.line-positions
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        \once \override Staff.Clef.X-extent = ##f
                                        \once \override Staff.Clef.extra-offset = #'(0.5 . 0)
                                        \staff-line-count 5
                                        \clef "alto"
                                        \afterGrace
                                        <
                                            \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                            \tweak Accidental.font-size #-2.5
                                            \tweak color #(x11-color 'LightSlateBlue)
                                            \tweak font-size #-2.5
                                            \tweak style #'harmonic-mixed
                                            bf''
                                            \tweak style #'harmonic-mixed
                                            cqs'''
                                        >2
                                        \p
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        - \tweak padding #10.25
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { IV, MSP } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -1
                                        \startTextSpan
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                cqs
                                                \tweak style #'harmonic
                                                cs
                                            >16
                                            )
                                        }
                                        \revert Staff.BarLine.bar-extent
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \override Dots.staff-position = #2
                                        \afterGrace
                                        <
                                            \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                            \tweak Accidental.font-size #-2.5
                                            \tweak color #(x11-color 'LightSlateBlue)
                                            \tweak font-size #-2.5
                                            \tweak style #'harmonic-mixed
                                            bf''
                                            \tweak style #'harmonic-mixed
                                            cqs'''
                                        >2.
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                cqs
                                                \tweak style #'harmonic
                                                cs
                                            >16
                                            )
                                        }
                                        r4
                                    }
                                    \override Dots.staff-position = #2
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf''
                                        \tweak style #'harmonic
                                        cqs'''
                                    >8
                                    (
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    ~
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf''
                                        \tweak style #'harmonic
                                        cqs'''
                                    >8.
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf''
                                        \tweak style #'harmonic
                                        cqs'''
                                    >8
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf''
                                        \tweak style #'harmonic
                                        cqs'''
                                    >8.
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf''
                                        \tweak style #'harmonic
                                        cqs'''
                                    >8
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf''
                                        \tweak style #'harmonic
                                        cqs'''
                                    >4.
                                    ~
                                    \afterGrace
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf''
                                        \tweak style #'harmonic
                                        cqs'''
                                    >4
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        <
                                            \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                            \tweak Accidental.font-size #-2.5
                                            \tweak color #(x11-color 'LightSlateBlue)
                                            \tweak font-size #-2.5
                                            \tweak style #'harmonic
                                            cqs
                                            \tweak style #'harmonic
                                            cs
                                        >16
                                        )
                                        \stopTextSpan
                                    }
                                }
                            }
                        }
                        \tag #'voice12
                        {
                            \context Staff = "cello staff"
                            {
                                \context Voice = "cello voice"
                                {
                                    \override Accidental.stencil = ##f
                                    \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                    \override Staff.Clef.stencil = #ly:text-interface::print
                                    \override Staff.Clef.text = \bow-clef
                                    \override Glissando.bound-details.left.padding = #0.5
                                    \override Glissando.bound-details.right.padding = #0.5
                                    \override Staff.NoteHead.no-ledgers = ##t
                                    \staff-line-count 3
                                    \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Violoncello }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vc. }
                                    \clef "treble"
                                    r32
                                    - \tweak padding #6.5
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { CLT on the side of the bridge } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2
                                    \startTextSpan
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''64
                                    _ #(make-dynamic-script
                                        (markup
                                            #:whiteout
                                            #:line (
                                                #:general-align Y -2 #:normal-text #:larger "“"
                                                #:hspace -0.1
                                                #:dynamic "mf"
                                                #:hspace -0.2
                                                #:general-align Y -2 #:normal-text #:larger "”"
                                                )
                                            )
                                        )
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    c'64
                                    ]
                                    r32
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''64
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    c'64
                                    ]
                                    r32
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''64
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    c'64
                                    ]
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    r32
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''64
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    c'64
                                    ]
                                    r32
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''64
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''64
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Staff.Stem.stemlet-length
                                    c'64
                                    \stopTextSpan
                                    ]
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Accidental.stencil
                                    \revert Staff.Clef.stencil
                                    \revert Glissando.bound-details.left.padding
                                    \revert Glissando.bound-details.right.padding
                                    \revert Staff.NoteHead.no-ledgers
                                    \revert Staff.StaffSymbol.line-positions
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        \once \override Staff.Clef.X-extent = ##f
                                        \once \override Staff.Clef.extra-offset = #'(0.5 . 0)
                                        \staff-line-count 5
                                        \clef "bass"
                                        \afterGrace
                                        <
                                            \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                            \tweak Accidental.font-size #-2.5
                                            \tweak color #(x11-color 'LightSlateBlue)
                                            \tweak font-size #-2.5
                                            \tweak style #'harmonic-mixed
                                            bf'
                                            \tweak style #'harmonic-mixed
                                            cqs''
                                        >2
                                        \p
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        - \tweak padding #9.5
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { IV, MSP } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -1
                                        \startTextSpan
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                cqs,
                                                \tweak style #'harmonic
                                                cs,
                                            >16
                                            )
                                        }
                                        \revert Staff.BarLine.bar-extent
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \override Dots.staff-position = #2
                                        \afterGrace
                                        <
                                            \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                            \tweak Accidental.font-size #-2.5
                                            \tweak color #(x11-color 'LightSlateBlue)
                                            \tweak font-size #-2.5
                                            \tweak style #'harmonic-mixed
                                            bf'
                                            \tweak style #'harmonic-mixed
                                            cqs''
                                        >2.
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                cqs,
                                                \tweak style #'harmonic
                                                cs,
                                            >16
                                            )
                                        }
                                        r4
                                    }
                                    \override Dots.staff-position = #2
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf'
                                        \tweak style #'harmonic
                                        cqs''
                                    >8
                                    (
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    ~
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf'
                                        \tweak style #'harmonic
                                        cqs''
                                    >8.
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf'
                                        \tweak style #'harmonic
                                        cqs''
                                    >8
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf'
                                        \tweak style #'harmonic
                                        cqs''
                                    >8.
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf'
                                        \tweak style #'harmonic
                                        cqs''
                                    >8
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf'
                                        \tweak style #'harmonic
                                        cqs''
                                    >4.
                                    ~
                                    \afterGrace
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        bf'
                                        \tweak style #'harmonic
                                        cqs''
                                    >4
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        <
                                            \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                            \tweak Accidental.font-size #-2.5
                                            \tweak color #(x11-color 'LightSlateBlue)
                                            \tweak font-size #-2.5
                                            \tweak style #'harmonic
                                            cqs,
                                            \tweak style #'harmonic
                                            cs,
                                        >16
                                        )
                                        \stopTextSpan
                                    }
                                }
                            }
                        }
                        \tag #'voice13
                        {
                            \context Staff = "contrabass staff"
                            {
                                \context Voice = "contrabass voice"
                                {
                                    \times 2/3
                                    {
                                        \override Accidental.stencil = ##f
                                        \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                        \override Staff.Clef.stencil = #ly:text-interface::print
                                        \override Staff.Clef.text = \bow-clef
                                        \override Glissando.bound-details.left.padding = #0.5
                                        \override Glissando.bound-details.right.padding = #0.5
                                        \override Staff.NoteHead.no-ledgers = ##t
                                        \staff-line-count 3
                                        \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Contrabass }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Cb. }
                                        \clef "treble"
                                        r16
                                        - \tweak padding #6.5
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { CLT on the side of the bridge } \hspace #0.5 }
                                        - \tweak bound-details.right.padding 2
                                        \startTextSpan
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        _ #(make-dynamic-script
                                            (markup
                                                #:whiteout
                                                #:line (
                                                    #:general-align Y -2 #:normal-text #:larger "“"
                                                    #:hspace -0.1
                                                    #:dynamic "mf"
                                                    #:hspace -0.2
                                                    #:general-align Y -2 #:normal-text #:larger "”"
                                                    )
                                                )
                                            )
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''16
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'16
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''16
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''16
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'16
                                        ]
                                    }
                                    r16
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''32
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    c'32
                                    ]
                                    r16
                                    \override Dots.staff-position = #2
                                    \override Staff.Stem.stemlet-length = 0.75
                                    c'''32
                                    [
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    c'''32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \revert Dots.staff-position
                                    \revert Staff.Stem.stemlet-length
                                    c'32
                                    ]
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Dots.staff-position
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        \override Dots.staff-position = #2
                                        \override Staff.Stem.stemlet-length = 0.75
                                        c'''32
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        c'''32
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \revert Staff.Stem.stemlet-length
                                        c'32
                                        ]
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        \afterGrace
                                        c'''2
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            c'16
                                        }
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \override Dots.staff-position = #2
                                        \afterGrace
                                        c'''2.
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            c'16
                                        }
                                        r4
                                        \stopTextSpan
                                        \revert Accidental.stencil
                                        \revert Staff.Clef.stencil
                                        \revert Glissando.bound-details.left.padding
                                        \revert Glissando.bound-details.right.padding
                                        \revert Staff.NoteHead.no-ledgers
                                        \revert Staff.StaffSymbol.line-positions
                                    }
                                    \override Dots.staff-position = #2
                                    \staff-line-count 5
                                    \clef "bass"
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        d'
                                        \tweak style #'harmonic
                                        eqs'
                                    >8
                                    \p
                                    (
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    - \tweak padding #8
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { IV, MSP } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -1
                                    \startTextSpan
                                    ~
                                    \revert Staff.BarLine.bar-extent
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        d'
                                        \tweak style #'harmonic
                                        eqs'
                                    >8.
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        d'
                                        \tweak style #'harmonic
                                        eqs'
                                    >8
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        d'
                                        \tweak style #'harmonic
                                        eqs'
                                    >8.
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        d'
                                        \tweak style #'harmonic
                                        eqs'
                                    >8
                                    ~
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        d'
                                        \tweak style #'harmonic
                                        eqs'
                                    >4.
                                    ~
                                    \afterGrace
                                    <
                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                        \tweak Accidental.font-size #-2.5
                                        \tweak color #(x11-color 'LightSlateBlue)
                                        \tweak font-size #-2.5
                                        \tweak style #'harmonic
                                        d'
                                        \tweak style #'harmonic
                                        eqs'
                                    >4
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        <
                                            \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                            \tweak Accidental.font-size #-2.5
                                            \tweak color #(x11-color 'LightSlateBlue)
                                            \tweak font-size #-2.5
                                            \tweak style #'harmonic
                                            eqs,
                                            \tweak style #'harmonic
                                            f,
                                        >16
                                        )
                                        \stopTextSpan
                                    }
                                }
                            }
                        }
                    >>
                }
            >>
        }
    >>
  %! abjad.LilyPondFile._get_format_pieces()
}
