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
            \time 4/8
            s1 * 1/2
            \time 9/16
            s1 * 9/16
            \once \override Score.TimeSignature.stencil = ##f
            \time 9/16
            s1 * 9/16
            \time 4/8
            s1 * 1/2
            \once \override Score.TimeSignature.stencil = ##f
            \time 4/8
            s1 * 1/2
            \time 5/8
            s1 * 5/8
            \time 3/8
            s1 * 3/8
            \once \override Score.TimeSignature.stencil = ##f
            \time 3/8
            s1 * 3/8
            \once \override Score.TimeSignature.stencil = ##f
              %! +SCORE
            \set Score.proportionalNotationDuration = #(ly:make-moment 1/100)
            \time 3/8
            s1 * 3/8
              %! +SCORE
            \set Score.proportionalNotationDuration = #(ly:make-moment 1/40)
            \once \override Score.TimeSignature.stencil = ##f
            \time 3/8
            s1 * 3/8
            \time 5/8
            s1 * 5/8
            \once \override Score.TimeSignature.stencil = ##f
            \time 5/8
            s1 * 5/8
            \time 4/8
            s1 * 1/2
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
                                    c'2
                                    c'4.
                                    ~
                                    c'8.
                                    c'4.
                                    ~
                                    c'8.
                                    c'2
                                    c'2
                                    c'4.
                                    \times 2/3
                                    {
                                        c'4
                                        c'8
                                    }
                                    r4.
                                    \override TupletNumber.text = \markup \scale #'(0.75 . 0.75) \score
                                        {
                                            \context Score = "Score"
                                            \with
                                            {
                                                \override SpacingSpanner.spacing-increment = 0.5
                                                proportionalNotationDuration = ##f
                                            }
                                            <<
                                                \context RhythmicStaff = "Rhythmic_Staff"
                                                \with
                                                {
                                                    \remove Time_signature_engraver
                                                    \remove Staff_symbol_engraver
                                                    \override Stem.direction = #up
                                                    \override Stem.length = 5
                                                    \override TupletBracket.bracket-visibility = ##t
                                                    \override TupletBracket.direction = #up
                                                    \override TupletBracket.minimum-length = 4
                                                    \override TupletBracket.padding = 1.25
                                                    \override TupletBracket.shorten-pair = #'(-1 . -1.5)
                                                    \override TupletBracket.springs-and-rods = #ly:spanner::set-spacing-rods
                                                    \override TupletNumber.font-size = 0
                                                    \override TupletNumber.text = #tuplet-number::calc-fraction-text
                                                    tupletFullLength = ##t
                                                }
                                                {
                                                    c'2.
                                                }
                                            >>
                                            \layout
                                            {
                                                indent = 0
                                                ragged-right = ##t
                                            }
                                        }
                                    \times 48/73
                                    {
                                        \set fontSize = #-3
                                        \my-hack-slash
                                        \override Staff.Beam.beam-thickness = #0.45
                                        \set stemLeftBeamCount = 0
                                        \set stemRightBeamCount = 1
                                        \override Staff.Stem.stemlet-length = 0.75
                                        a'64
                                        \pp
                                        [
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        )
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \pp
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        )
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \pp
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        )
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \pp
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        )
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \pp
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 0
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        )
                                        ]
                                        \set fontSize = #-1
                                        \revert Staff.Beam.beam-thickness
                                    }
                                    \revert TupletNumber.text
                                    c'4.
                                    ~
                                    c'4.
                                    c'4
                                    ~
                                    c'4
                                    c'4.
                                    ~
                                    c'2
                                }
                            }
                        }
                        \tag #'voice2
                        {
                            \context Staff = "oboe staff"
                            {
                                \context Voice = "oboe voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Oboe }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Ob. }
                                    c'2
                                    c'4.
                                    ~
                                    c'8.
                                    c'4.
                                    ~
                                    c'8.
                                    c'2
                                    c'2
                                    c'4.
                                    \times 2/3
                                    {
                                        c'4
                                        c'8
                                    }
                                    r4.
                                    r4.
                                    r4.
                                    c'4.
                                    c'4.
                                    ~
                                    c'4
                                    c'4
                                    c'8
                                    c'8
                                    c'8
                                    ~
                                    c'8
                                    c'4.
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
                                    c'2
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 9/8
                                    {
                                        c'8.
                                        c'16
                                        c'16
                                        c'8
                                        c'16
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 10/8
                                    {
                                        c'16.
                                        c'32
                                        c'32
                                        c'32
                                        c'16
                                    }
                                    c'16
                                    ~
                                    c'32
                                    c'32
                                    c'16
                                    c'32
                                    c'32
                                    c'16.
                                    c'32
                                    ~
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    c'16.
                                    c'32
                                    c'16
                                    c'32
                                    c'16
                                    c'16
                                    ~
                                    c'8
                                    c'16
                                    c'16
                                    c'8
                                    c'8.
                                    c'8.
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                    }
                                    \override Dots.staff-position = #2
                                    dqf4
                                    \p
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    cqs8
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
                                    \override Staff.Stem.stemlet-length = 0.75
                                    cqs16
                                    [
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    dqf16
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
                                    dqf8
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    \revert Staff.Stem.stemlet-length
                                    cqs8
                                    ]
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
                                    cqs8
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    \afterGrace
                                    dqf4
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                        cqs16
                                        )
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'16
                                        c'16.
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'16
                                        c'32
                                        c'16.
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 10/8
                                    {
                                        c'8
                                        c'16
                                        c'16
                                        c'8.
                                        c'16
                                    }
                                    c'8
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    ~
                                    c'8
                                    c'32.
                                    c'64
                                    c'64
                                    c'64
                                    ~
                                    c'64
                                    c'64
                                    c'8
                                    ~
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    c'8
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
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion I }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. I }
                                    c'4
                                    c'4
                                    c'8.
                                    ~
                                    c'16
                                    c'8
                                    ~
                                    c'16
                                    c'8
                                    c'8
                                    c'16
                                    ~
                                    c'16
                                    c'8
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    \times 4/5
                                    {
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    c'16
                                    c'16
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                    }
                                    c'8.
                                    c'8.
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                    }
                                    r4.
                                    r4.
                                    r4.
                                    c'32.
                                    c'32.
                                    c'32.
                                    c'32.
                                    c'16.
                                    c'16.
                                    c'8
                                    c'8
                                    c'8.
                                    c'8.
                                    c'4
                                    c'4.
                                    ~
                                    c'4
                                    c'8
                                    c'8
                                }
                            }
                        }
                        \tag #'voice5
                        {
                            \context Staff = "percussion 2 staff"
                            {
                                \context Voice = "percussion 2 voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion II }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. II }
                                    c'4
                                    c'4
                                    c'8.
                                    ~
                                    c'16
                                    c'8
                                    ~
                                    c'16
                                    c'8
                                    c'8
                                    c'16
                                    ~
                                    c'16
                                    c'8
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    \times 4/5
                                    {
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    c'16
                                    c'16
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                    }
                                    c'8.
                                    c'8.
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                    }
                                    r4.
                                    r4.
                                    \override TupletNumber.text = \markup \scale #'(0.75 . 0.75) \score
                                        {
                                            \context Score = "Score"
                                            \with
                                            {
                                                \override SpacingSpanner.spacing-increment = 0.5
                                                proportionalNotationDuration = ##f
                                            }
                                            <<
                                                \context RhythmicStaff = "Rhythmic_Staff"
                                                \with
                                                {
                                                    \remove Time_signature_engraver
                                                    \remove Staff_symbol_engraver
                                                    \override Stem.direction = #up
                                                    \override Stem.length = 5
                                                    \override TupletBracket.bracket-visibility = ##t
                                                    \override TupletBracket.direction = #up
                                                    \override TupletBracket.minimum-length = 4
                                                    \override TupletBracket.padding = 1.25
                                                    \override TupletBracket.shorten-pair = #'(-1 . -1.5)
                                                    \override TupletBracket.springs-and-rods = #ly:spanner::set-spacing-rods
                                                    \override TupletNumber.font-size = 0
                                                    \override TupletNumber.text = #tuplet-number::calc-fraction-text
                                                    tupletFullLength = ##t
                                                }
                                                {
                                                    c'4.
                                                }
                                            >>
                                            \layout
                                            {
                                                indent = 0
                                                ragged-right = ##t
                                            }
                                        }
                                    \times 2/3
                                    {
                                        \set fontSize = #-3
                                        \my-hack-slash
                                        \override Staff.Beam.beam-thickness = #0.45
                                        \set stemLeftBeamCount = 0
                                        \set stemRightBeamCount = 1
                                        \override Staff.Stem.stemlet-length = 0.75
                                        ef'64
                                        \ff
                                        ^ \markup \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { w/ soft yarn mallets }
                                        [
                                        (
                                        \>
                                        \sustainOn
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'''64
                                        \pp
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'''64
                                        \pp
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'''64
                                        \pp
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'''64
                                        \pp
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 0
                                        \revert Staff.Stem.stemlet-length
                                        a'64
                                        \ff
                                        )
                                        \sustainOff
                                        ]
                                        \set fontSize = #-1
                                        \revert Staff.Beam.beam-thickness
                                    }
                                    \revert TupletNumber.text
                                    c'32.
                                    c'32.
                                    c'32.
                                    c'32.
                                    c'16.
                                    c'16.
                                    c'8
                                    c'8
                                    c'8.
                                    c'8.
                                    c'4
                                    c'8
                                    c'8
                                    c'8
                                    ~
                                    c'2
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
                            c'2
                            c'4.
                            ~
                            c'8.
                            c'4.
                            ~
                            c'8.
                            c'2
                            c'2
                            c'4.
                            \times 2/3
                            {
                                c'4
                                c'8
                            }
                            r4.
                            r4.
                            r4.
                            c'4.
                            c'2
                            ~
                            c'8
                            c'4
                            c'8
                            c'4
                            c'4.
                            c'8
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
                            c'2
                            c'4.
                            ~
                            c'8.
                            c'4.
                            ~
                            c'8.
                            c'2
                            c'2
                            c'4.
                            \times 2/3
                            {
                                c'4
                                c'8
                            }
                            r4.
                            r4.
                            r4.
                            c'4.
                            ~
                            c'4.
                            c'4
                            ~
                            c'4
                            c'8
                            c'4
                            c'2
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
                                    r2
                                    r4.
                                    r8.
                                    r4.
                                    r8.
                                    r2
                                    r2
                                    r4.
                                    r4
                                    r4.
                                    r4.
                                    r4.
                                    r4.
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2
                                }
                            }
                        }
                        \tag #'voice9
                        {
                            \context Staff = "piano 2 staff"
                            {
                                \context Voice = "piano 2 voice"
                                {
                                    r2
                                    r4.
                                    r8.
                                    r4.
                                    r8.
                                    r2
                                    r2
                                    r4.
                                    r4
                                    r4.
                                    r4.
                                    r4.
                                    r4.
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2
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
                                    r2
                                    r4.
                                    r8.
                                    r4.
                                    r8.
                                    r2
                                    r2
                                    r4.
                                    r4
                                    <a'! aqs'!>4.
                                    \f
                                    - \tweak padding #6.75
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Senza vib. } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2.5
                                    \startTextSpan
                                    ~
                                    <a' aqs'>4.
                                    ~
                                    \afterGrace
                                    <a' aqs'>4.
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        ^ \stop-on-string
                                        \stopTextSpan
                                    }
                                    r4.
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2
                                }
                            }
                        }
                        \tag #'voice11
                        {
                            \context Staff = "viola staff"
                            {
                                \context Voice = "viola voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Viola }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vla. }
                                    \clef "alto"
                                    r2
                                    r4.
                                    r8.
                                    r4.
                                    r8.
                                    r2
                                    r2
                                    r4.
                                    r4
                                    <
                                        \tweak Accidental.stencil #ly:text-interface::print
                                        \tweak Accidental.text \one-eighth-flat-markup
                                        af'!
                                        a'!
                                    >4.
                                    \f
                                    - \tweak padding #6
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Senza vib. } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2.5
                                    \startTextSpan
                                    ~
                                    <
                                        \tweak Accidental.stencil #ly:text-interface::print
                                        \tweak Accidental.text \one-eighth-flat-markup
                                        af'
                                        a'
                                    >4.
                                    ~
                                    \afterGrace
                                    <
                                        \tweak Accidental.stencil #ly:text-interface::print
                                        \tweak Accidental.text \one-eighth-flat-markup
                                        af'
                                        a'
                                    >4.
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        ^ \stop-on-string
                                        \stopTextSpan
                                    }
                                    r4.
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2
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
                                    c'4
                                    c'4
                                    c'8.
                                    ~
                                    c'16
                                    c'8
                                    ~
                                    c'16
                                    c'8
                                    c'8
                                    c'16
                                    ~
                                    c'16
                                    c'8
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    \times 4/5
                                    {
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    c'16
                                    c'16
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                    }
                                    c'8.
                                    c'8.
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                        \revert Accidental.stencil
                                        \revert Staff.Clef.stencil
                                        \revert Glissando.bound-details.left.padding
                                        \revert Glissando.bound-details.right.padding
                                        \revert Staff.NoteHead.no-ledgers
                                        \revert Staff.StaffSymbol.line-positions
                                    }
                                    \staff-line-count 5
                                    \clef "bass"
                                    <c, a,>4.
                                    \fff
                                    - \tweak padding #7.5
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \box \fontsize #0 { \column { \line { III + IV } \line { Senza vib. }  } } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2
                                    \startTextSpan
                                    ~
                                    \revert Staff.BarLine.bar-extent
                                    <c, a,>4.
                                    ~
                                    \afterGrace
                                    <c, a,>4.
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        _ \stop-on-string
                                        \stopTextSpan
                                    }
                                    c'4
                                    c'8
                                    c'8
                                    \times 4/5
                                    {
                                        c'8
                                        c'8
                                        c'16
                                    }
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'8
                                        c'8
                                    }
                                    c'4
                                    c'4.
                                    ~
                                    c'8
                                    c'8
                                    c'4
                                }
                            }
                        }
                        \tag #'voice13
                        {
                            \context Staff = "contrabass staff"
                            {
                                \context Voice = "contrabass voice"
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
                                    c'4
                                    c'4
                                    c'8.
                                    ~
                                    c'16
                                    c'8
                                    ~
                                    c'16
                                    c'8
                                    c'8
                                    c'16
                                    ~
                                    c'16
                                    c'8
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    \times 4/5
                                    {
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    c'16
                                    c'16
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                    }
                                    c'8.
                                    c'8.
                                    \times 2/3
                                    {
                                        c'8
                                        c'8
                                        c'8
                                        \revert Accidental.stencil
                                        \revert Staff.Clef.stencil
                                        \revert Glissando.bound-details.left.padding
                                        \revert Glissando.bound-details.right.padding
                                        \revert Staff.NoteHead.no-ledgers
                                        \revert Staff.StaffSymbol.line-positions
                                    }
                                    \staff-line-count 5
                                    \clef "bass"
                                    <e, b,>4.
                                    \fff
                                    - \tweak padding #8
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \box \fontsize #0 { \column { \line { III + IV } \line { Senza vib. }  } } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2
                                    \startTextSpan
                                    ~
                                    \revert Staff.BarLine.bar-extent
                                    <e, b,>4.
                                    ~
                                    \afterGrace
                                    <e, b,>4.
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        _ \stop-on-string
                                        \stopTextSpan
                                    }
                                    c'4
                                    c'8
                                    c'8
                                    \times 4/5
                                    {
                                        c'8
                                        c'8
                                        c'16
                                    }
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'8
                                        c'8
                                    }
                                    c'4
                                    c'4.
                                    c'8
                                    c'4.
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
