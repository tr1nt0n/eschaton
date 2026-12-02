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
            \time 3/8
            s1 * 3/8
            \time 5/16
            s1 * 5/16
            \once \override Score.TimeSignature.stencil = ##f
            \time 5/16
            s1 * 5/16
            \time 6/16
            s1 * 3/8
            \time 2/8
            s1 * 1/4
            \time 5/8
            s1 * 5/8
            \time 7/8
            s1 * 7/8
            \time 5/16
            s1 * 5/16
            \once \override Score.TimeSignature.stencil = ##f
            \time 5/16
            s1 * 5/16
            \time 5/8
            s1 * 5/8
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
                                        c'8
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'8
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'8
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        c'4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        c'4
                                    }
                                    r16
                                    c'8
                                    r16
                                    c'8
                                    \times 2/3
                                    {
                                        r16
                                        c'8
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'8
                                    }
                                    r32
                                    c'32
                                    r32
                                    c'32
                                    r16
                                    c'16
                                    r16
                                    c'16
                                    ~
                                    c'16
                                    r16
                                    c'8
                                    \times 2/3
                                    {
                                        r8
                                        c'4
                                    }
                                    r16
                                    c'16
                                    ~
                                    c'16
                                    r16
                                    r32
                                    c'16.
                                    r16
                                    c'16
                                    ~
                                    c'8
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'8.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'8.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r8
                                        c'4.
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
                                        c'2
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'2.
                                        r4
                                    }
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'4.
                                    ~
                                    c'4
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
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion I }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. I }
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        c'16
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        c'16
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    r16
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    r16
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    \times 2/3
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        c'2
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'2.
                                        r4
                                    }
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'4.
                                    ~
                                    c'4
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
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        c'2
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'2.
                                        r4
                                    }
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'4.
                                    ~
                                    c'4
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
                                c'32
                                r32
                                c'32
                                r32
                            }
                            r32.
                            c'32.
                            r32
                            r64
                            c'32.
                            r16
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
                                r32
                                c'32
                                r32
                                c'32
                                r32
                                c'32
                            }
                            \tweak text #tuplet-number::calc-fraction-text
                            \times 6/5
                            {
                                r32
                                c'32
                                r32
                                c'32
                                r32
                            }
                            r16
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
                                        c'64
                                        r32
                                        c'64
                                        r32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/7
                                    {
                                        r32
                                        c'32
                                        r16
                                        c'32
                                        r16
                                    }
                                    r16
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
                                    c'16.
                                    r32
                                    c'16.
                                    r32
                                    c'16.
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'8.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'8.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        c'8.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        c'8.
                                    }
                                    r32
                                    c'16.
                                    r32
                                    c'16.
                                    r32
                                    c'32
                                    r32
                                    c'32
                                    r16
                                    c'16
                                    r16.
                                    c'32
                                    ~
                                    c'16
                                    r16
                                    r32
                                    c'16.
                                    \times 2/3
                                    {
                                        r8
                                        c'4
                                    }
                                    r16
                                    c'16
                                    ~
                                    c'16
                                    r16
                                    c'8
                                    \times 2/3
                                    {
                                        r8
                                        c'4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'8.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'8.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r8
                                        c'4.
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
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Viola }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vla. }
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        c'16
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        r8
                                        c'16
                                        c'16
                                        c'16
                                        c'16
                                    }
                                    r16
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    r16
                                    c'32
                                    c'32
                                    c'32
                                    c'32
                                    \times 2/3
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \times 2/3
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        c'2
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'2.
                                        r4
                                    }
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'4.
                                    ~
                                    c'4
                                }
                            }
                        }
                        \tag #'voice12
                        {
                            \context Staff = "cello staff"
                            {
                                \context Voice = "cello voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Violoncello }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vc. }
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/4
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        r16
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    r32
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    c'64
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        c'2
                                        r4
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'2.
                                        r4
                                    }
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'4.
                                    ~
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
                                        - \tweak padding #9
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { CLT on the side of the bridge } \hspace #0.5 }
                                        - \tweak bound-details.right.padding 2
                                        \startTextSpan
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
                                    c'8
                                    ~
                                    \revert Staff.BarLine.bar-extent
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'8.
                                    ~
                                    c'8
                                    ~
                                    c'4.
                                    ~
                                    \revert Dots.staff-position
                                    \afterGrace
                                    c'4
                                    {
                                        \once \override Flag.stroke-style = #"grace"
                                        c'16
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
