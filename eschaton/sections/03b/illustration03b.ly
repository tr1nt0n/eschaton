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
            \noBreak
            \time 3/8
            s1 * 3/8
            \break
              %! +SCORE
            \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (4.5 20 20 20 20 20 30 20 20)))
            \time 4/8
            s1 * 1/2
            \noBreak
            \time 5/8
            s1 * 5/8
            \break
            \once \override Score.TimeSignature.stencil = ##f
            \time 5/8
            s1 * 5/8
            \noBreak
            \time 3/8
            s1 * 3/8
            \once \override Score.BarLine.transparent = ##f
            \break
            \once \override Score.BarLine.glyph-name = ".|:" 
            \tweak text " ×5 " \startMeasureSpanner
            \bar ".|:"
            \time 7/16
            s1 * 7/16
            \noBreak
            \once \override Score.TimeSignature.stencil = ##f
            \time 7/16
            s1 * 7/16
            \noBreak
            \time 5/8
            s1 * 5/8
            \bar ":|."
            \pageBreak
            \stopMeasureSpanner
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
                                    \times 4/5
                                    {
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Flute }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Fl. }
                                        \tweak style #'la
                                        af'16.
                                        - \tweak X-extent ##f
                                        - \tweak padding 0
                                        ^ \markup {
                                                    \hspace #-0.5
                                                    \override #'(font-name . "ekmelos")
                                                    \fontsize #7
                                                    {
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                    }
                                                }
                                        [
                                        (
                                        - \tweak padding #12.5
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Air } \hspace #0.5 }
                                        - \tweak bound-details.right.padding 2
                                        \startTextSpan
                                        \tweak style #'la
                                        bqf'16
                                        )
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/5
                                    {
                                        r32
                                        [
                                        \tweak style #'la
                                        bqf'32
                                        - \tweak X-extent ##f
                                        - \tweak padding 0
                                        ^ \markup {
                                                    \hspace #-0.5
                                                    \override #'(font-name . "ekmelos")
                                                    \fontsize #7
                                                    {
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                    }
                                                }
                                        (
                                        \tweak style #'la
                                        aqf'32
                                        )
                                        cqs''16
                                        \mf
                                        \stopTextSpan
                                        ]
                                        (
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/5
                                    {
                                        bf'16
                                        [
                                        bqf'16.
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 8/7
                                    {
                                        c''8
                                        )
                                        r16.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/7
                                    {
                                        \tweak style #'la
                                        b'4
                                        \pp
                                        - \tweak X-extent ##f
                                        - \tweak padding 0
                                        ^ \markup {
                                                    \hspace #-0.5
                                                    \override #'(font-name . "ekmelos")
                                                    \fontsize #7
                                                    {
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                    }
                                                }
                                        - \tweak padding #11.75
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Air } \hspace #0.5 }
                                        - \tweak bound-details.right.padding 2
                                        \startTextSpan
                                        \tweak style #'la
                                        bf'16
                                        - \tweak X-extent ##f
                                        - \tweak padding 0
                                        ^ \markup {
                                                    \hspace #-0.5
                                                    \override #'(font-name . "ekmelos")
                                                    \fontsize #7
                                                    {
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                    }
                                                }
                                        [
                                        (
                                        \tweak style #'la
                                        c'16
                                        \tweak style #'la
                                        bqf'16
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/7
                                    {
                                        \tweak style #'la
                                        dqf'8.
                                        )
                                        \tweak style #'la
                                        a'4
                                        (
                                    }
                                    \tweak style #'la
                                    cs'8
                                    [
                                    ~
                                    \tweak style #'la
                                    cs'16
                                    \tweak style #'la
                                    af'16
                                    ~
                                    \tweak style #'la
                                    af'8
                                    )
                                    ]
                                    \times 2/3
                                    {
                                        r8
                                        \stopTextSpan
                                        \tweak style #'la
                                        ef'8
                                        - \tweak X-extent ##f
                                        - \tweak padding 0
                                        ^ \markup {
                                                    \hspace #-0.5
                                                    \override #'(font-name . "ekmelos")
                                                    \fontsize #7
                                                    {
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                    }
                                                }
                                        [
                                        - \tweak padding #10.75
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Air } \hspace #0.5 }
                                        - \tweak bound-details.right.padding 2
                                        \startTextSpan
                                        _ (
                                        \tweak style #'la
                                        gqs'8
                                        ]
                                    }
                                    \times 8/11
                                    {
                                        \tweak style #'la
                                        cs'8
                                        - \tweak X-extent ##f
                                        - \tweak padding 0
                                        ^ \markup {
                                                    \hspace #-0.5
                                                    \override #'(font-name . "ekmelos")
                                                    \fontsize #7
                                                    {
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe610
                                                            }
                                                            \hspace #-0.77
                                                            {
                                                                \char ##xe611
                                                            }
                                                    }
                                                }
                                        [
                                        \tweak style #'la
                                        aqs'8
                                        \tweak style #'la
                                        dqs'16.
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 12/11
                                    {
                                        \tweak style #'la
                                        gqs'8
                                        )
                                        [
                                        r8
                                        \stopTextSpan
                                        eqs''16.
                                        \mp
                                        ]
                                        (
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 12/11
                                    {
                                        f''32
                                        [
                                        dqs'''32
                                        g'''32
                                        )
                                        ef'''8
                                        (
                                        f'''8
                                        )
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        e'''16..
                                        [
                                        (
                                        \set stemLeftBeamCount = 2
                                        \set stemRightBeamCount = 1
                                        fqs'''16..
                                        )
                                        \tweak text #tuplet-number::calc-fraction-text
                                        \times 5/6
                                        {
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 2
                                            r16
                                            fqs'''16
                                            (
                                            e'''16
                                            ]
                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        f'''16..
                                        [
                                        ef'''8
                                        ~
                                        ef'''32
                                        g'''16..
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        dqs'''4
                                        ~
                                        dqs'''16
                                        )
                                        r8..
                                        f'''8..
                                    }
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
                                    r2
                                    r4.
                                    r2
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r4.
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        c'16..
                                        c'8
                                        ~
                                        c'32
                                        \tweak text #tuplet-number::calc-fraction-text
                                        \times 7/6
                                        {
                                            r32
                                            c'32
                                            c'32
                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        c'8
                                        ~
                                        c'32
                                        c'16..
                                        c'16..
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        c'8..
                                        r8..
                                        c'4
                                        ~
                                        c'16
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
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Bass Clarinet }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Bcl. }
                                        c'16.
                                        c'16.
                                        \times 2/3
                                        {
                                            r32
                                            c'32
                                            c'32
                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'16.
                                        c'16
                                        c'16.
                                    }
                                    c'32
                                    r32.
                                    c'32.
                                    \times 8/11
                                    {
                                        c'32
                                        c'32
                                        c'32
                                        c'32
                                        c'32.
                                    }
                                    \times 8/11
                                    {
                                        r32
                                        c'32
                                        c'32
                                        c'32.
                                        c'32
                                    }
                                    \times 8/11
                                    {
                                        c'32.
                                        c'32
                                        r32
                                        c'32
                                        c'32
                                    }
                                    c'8
                                    c'8
                                    ~
                                    c'16
                                    c'16
                                    ~
                                    c'8
                                    c'16.
                                    c'32
                                    ~
                                    c'16
                                    r32
                                    c'32
                                    c'32
                                    c'16.
                                    c'8
                                    c'8
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 8/7
                                    {
                                        c'16.
                                        r16
                                        c'16
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/7
                                    {
                                        \times 2/3
                                        {
                                            c'16
                                            c'16
                                            c'16
                                        }
                                        c'8
                                        c'8.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/7
                                    {
                                        r8
                                        c'8.
                                        c'8
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        c'16..
                                        c'8
                                        ~
                                        c'32
                                        \tweak text #tuplet-number::calc-fraction-text
                                        \times 7/6
                                        {
                                            r32
                                            c'32
                                            c'32
                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        c'8
                                        ~
                                        c'32
                                        c'16..
                                        c'16..
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        c'8..
                                        r8..
                                        c'4
                                        ~
                                        c'16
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
                                    \override Dots.staff-position = #2
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion I }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. I }
                                    e'16
                                    \p
                                    ^ \markup \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { w/ soft yarn mallets }
                                    [
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \afterGrace
                                    a'16
                                    ]
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                        e'16
                                        )
                                    }
                                    r8
                                    \override Dots.staff-position = #2
                                    e'16
                                    [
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
                                    e'64
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    a'32.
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
                                    \afterGrace
                                    a'32
                                    [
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
                                        e'16
                                        )
                                    }
                                    r16.
                                    ]
                                    r16
                                    [
                                    \override Dots.staff-position = #2
                                    e'16
                                    ]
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
                                    e'64
                                    [
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    a'64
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
                                    \afterGrace
                                    a'16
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
                                        e'16
                                        )
                                    }
                                    r32
                                    ]
                                    r8
                                    \override Dots.staff-position = #2
                                    g'32
                                    [
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \afterGrace
                                    e''32
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                        g'16
                                        )
                                    }
                                    r16
                                    ]
                                    \override Dots.staff-position = #2
                                    g'32.
                                    [
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \afterGrace
                                    e''32.
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                        g'16
                                        )
                                    }
                                    r32
                                    ]
                                    r16
                                    [
                                    \override Dots.staff-position = #2
                                    f'32.
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    b'64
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
                                    \afterGrace
                                    b'32
                                    [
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
                                        f'16
                                        )
                                    }
                                    r16.
                                    ]
                                    \override Dots.staff-position = #2
                                    c'16.
                                    [
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    a'32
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
                                    \afterGrace
                                    a'16
                                    [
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
                                        c'16
                                        )
                                    }
                                    r16
                                    ]
                                    r8
                                    \override Dots.staff-position = #2
                                    c'16
                                    [
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    \afterGrace
                                    a'16
                                    ]
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                        c'16
                                        )
                                    }
                                    r8
                                    \override Dots.staff-position = #2
                                    d'8
                                    [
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
                                    d'32
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    c''16.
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
                                    \afterGrace
                                    c''16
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
                                        d'16
                                        )
                                    }
                                    r16
                                    ]
                                    r4
                                    \override Dots.staff-position = #2
                                    f'16.
                                    [
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    e''32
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
                                    \afterGrace
                                    e''16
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
                                        f'16
                                        )
                                    }
                                    r16
                                    r8
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        \override Dots.staff-position = #2
                                        b'8
                                        [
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
                                        b'32
                                        \set stemLeftBeamCount = 2
                                        \set stemRightBeamCount = 1
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        \afterGrace
                                        e''16..
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            a''16
                                            )
                                        }
                                        \tweak text #tuplet-number::calc-fraction-text
                                        \times 7/6
                                        {
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            r32
                                            \override Dots.staff-position = #2
                                            b'32
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''32
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        d''16..
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        b''16..
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        g''8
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
                                        g''32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        \afterGrace
                                        c'''8..
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            a''16
                                            )
                                        }
                                        r4
                                        r16
                                        \override Dots.staff-position = #2
                                        \afterGrace
                                        b''8..
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            f'''16
                                            )
                                        }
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
                                    <<
                                        \context Voice = "percussion 2 voice temp 1"
                                        {
                                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion II }
                                              %! +SCORE
                                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. II }
                                            \voiceOne
                                            ef'''16
                                            :128
                                            - \tweak padding #13
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { (Bristle-stick tremolo) } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -4
                                            \startTextSpanOne
                                            r16
                                            r16
                                            ef'''16
                                            :128
                                            r8
                                            ef'''16
                                            :128
                                            r16
                                            ef'''16
                                            :128
                                            r16
                                            ef'''16
                                            :128
                                            r16
                                            ef'''16
                                            :128
                                            r16
                                            ef'''16
                                            :128
                                            r16
                                            ef'''16
                                            :128
                                            r16
                                            r16
                                            ef'''16
                                            :128
                                            \stopTextSpanOne
                                            r8
                                        }
                                        \context Voice = "handle voice"
                                        {
                                            \override Voice.NoteHead.no-ledgers = ##t
                                            \voiceTwo
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r8
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r16
                                            \tweak style #'cross
                                            a16
                                            :128
                                            \once \override Dots.transparent = ##t
                                            \once \override Rest.transparent = ##t
                                            r8
                                        }
                                    >>
                                    \oneVoice
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r4.
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        \override Dots.staff-position = #2
                                        f8
                                        \p
                                        - \tweak padding #11
                                        ^ \markup \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { w/ soft yarn mallets }
                                        [
                                        (
                                          %! abjad.glissando(7)
                                        - \abjad-zero-padding-glissando
                                          %! abjad.glissando(7)
                                        \glissando
                                        - \tweak padding #11
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Motor ON 5% } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -2
                                        \startTextSpan
                                        \sustainOn
                                        ~
                                          %! abjad.glissando(1)
                                        \hide NoteHead
                                          %! abjad.glissando(1)
                                        \override Accidental.stencil = ##f
                                          %! abjad.glissando(1)
                                        \override NoteColumn.glissando-skip = ##t
                                          %! abjad.glissando(1)
                                        \override NoteHead.no-ledgers = ##t
                                        f32
                                        \set stemLeftBeamCount = 2
                                        \set stemRightBeamCount = 1
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        \afterGrace
                                        b16..
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            e'16
                                            )
                                            \sustainOff
                                        }
                                        \tweak text #tuplet-number::calc-fraction-text
                                        \times 7/6
                                        {
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            r32
                                            \override Dots.staff-position = #2
                                            e'32
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \sustainOn
                                            c''32
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        g'16..
                                        [
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        f''16..
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        b'8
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
                                        b'32
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                          %! abjad.glissando(6)
                                        \revert Accidental.stencil
                                          %! abjad.glissando(6)
                                        \revert NoteColumn.glissando-skip
                                          %! abjad.glissando(6)
                                        \revert NoteHead.no-ledgers
                                          %! abjad.glissando(6)
                                        \undo \hide NoteHead
                                        \afterGrace
                                        b''8..
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            f''16
                                            )
                                            \sustainOff
                                        }
                                        r4
                                        r16
                                        \override Dots.staff-position = #2
                                        \afterGrace
                                        b''8..
                                        (
                                        - \abjad-zero-padding-glissando
                                        \glissando
                                        \sustainOn
                                        {
                                            \revert Dots.staff-position
                                            \once \override Flag.stroke-style = #"grace"
                                            a'''16
                                            )
                                            \stopTextSpan
                                            \sustainOff
                                        }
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
                            r2
                            r4.
                            r2
                            r4.
                            r4
                            r4.
                            r4
                            r4.
                            r4..
                            r4..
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
                            r2
                            r4.
                            r2
                            r4.
                            r4
                            r4.
                            r4
                            r4.
                            r4..
                            r4..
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
                                    \ottava 2
                                    \set GrandStaff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Piano }
                                      %! +SCORE
                                    \set GrandStaff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Pno. }
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >16
                                    :128
                                    - \stopped
                                    \arpeggio
                                    r16
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >16
                                    :128
                                    - \stopped
                                    \arpeggio
                                    r16
                                    r16
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >16
                                    :128
                                    - \stopped
                                    \arpeggio
                                    r8
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >16
                                    :128
                                    - \stopped
                                    \arpeggio
                                    r16
                                    r8
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >16
                                    :128
                                    - \stopped
                                    \arpeggio
                                    r16
                                    r8
                                    r16
                                    <
                                        \tweak style #'cross
                                        as''''
                                        \tweak style #'cross
                                        b''''
                                        \tweak style #'cross
                                        c'''''
                                    >16
                                    :128
                                    - \stopped
                                    \arpeggio
                                    \ottava 0
                                    r4
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r4.
                                    r4..
                                    r4..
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
                                    r2
                                    r4.
                                    r2
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r4.
                                    r4..
                                    r4..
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
                                    <<
                                        \context Voice = "ricochet 2 lower voice"
                                        {
                                            \override Dots.staff-position = #2
                                            \once \override Slur.positions = #'(-30 . -30)
                                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Violin }
                                              %! +SCORE
                                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vn. }
                                            \voiceTwo
                                            \override Voice.TupletBracket.direction = #UP
                                            \override Voice.TupletBracket.outside-staff-priority = #500
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                c'''
                                                \tweak style #'harmonic
                                                d'''
                                            >32.
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                dqf'''
                                                \tweak style #'harmonic
                                                eqf'''
                                            >32.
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
                                                    c'''
                                                    \tweak style #'harmonic
                                                    d'''
                                                >16
                                                )
                                            }
                                            r32
                                            ]
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 9/8
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    c'''
                                                    \tweak style #'harmonic
                                                    d'''
                                                >16
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    dqf'''
                                                    \tweak style #'harmonic
                                                    eqf'''
                                                >16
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
                                                        c'''
                                                        \tweak style #'harmonic
                                                        d'''
                                                    >16
                                                    )
                                                }
                                            }
                                            r32.
                                            ]
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 9/8
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    dqf'''
                                                    \tweak style #'harmonic
                                                    eqf'''
                                                >16
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    ef'''
                                                    \tweak style #'harmonic
                                                    f'''
                                                >16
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
                                                        dqf'''
                                                        \tweak style #'harmonic
                                                        eqf'''
                                                    >16
                                                    )
                                                }
                                            }
                                            r32.
                                            ]
                                            \override Dots.staff-position = #2
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                dqf'''
                                                \tweak style #'harmonic
                                                eqf'''
                                            >16.
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                ef'''
                                                \tweak style #'harmonic
                                                f'''
                                            >32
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
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                ef'''
                                                \tweak style #'harmonic
                                                f'''
                                            >16
                                            [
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
                                                    dqf'''
                                                    \tweak style #'harmonic
                                                    eqf'''
                                                >16
                                                )
                                            }
                                            r16
                                            ]
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/4
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    dqf'''
                                                    \tweak style #'harmonic
                                                    eqf'''
                                                >16.
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                - \tweak Beam.positions #'(-3 . -7)
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    ef'''
                                                    \tweak style #'harmonic
                                                    f'''
                                                >16.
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
                                                        dqf'''
                                                        \tweak style #'harmonic
                                                        eqf'''
                                                    >16
                                                    )
                                                }
                                                r16
                                                ]
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/4
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    b''
                                                    \tweak style #'harmonic
                                                    cqs'''
                                                >16.
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    c'''
                                                    \tweak style #'harmonic
                                                    dqf'''
                                                >16.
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
                                                        b''
                                                        \tweak style #'harmonic
                                                        cqs'''
                                                    >16
                                                    )
                                                }
                                                r16
                                                ]
                                            }
                                            \override Dots.staff-position = #2
                                            \once \override Slur.positions = #'(-30 . -30)
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                gqs
                                                \tweak style #'harmonic
                                                a
                                            >32.
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            - \tweak padding #6.5
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { IV } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -2
                                            \startTextSpanOne
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                aqf
                                                \tweak style #'harmonic
                                                bf
                                            >32.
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
                                                    gqs
                                                    \tweak style #'harmonic
                                                    a
                                                >16
                                                )
                                            }
                                            r32
                                            ]
                                            r16
                                            [
                                            \override Dots.staff-position = #2
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                gqs
                                                \tweak style #'harmonic
                                                a
                                            >16
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            ]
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
                                                gqs
                                                \tweak style #'harmonic
                                                a
                                            >32.
                                            [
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
                                                aqf
                                                \tweak style #'harmonic
                                                bf
                                            >64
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
                                                aqf
                                                \tweak style #'harmonic
                                                bf
                                            >16
                                            ]
                                            ~
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                aqf
                                                \tweak style #'harmonic
                                                bf
                                            >32
                                            [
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
                                                    gqs
                                                    \tweak style #'harmonic
                                                    a
                                                >16
                                                )
                                            }
                                            r16.
                                            ]
                                            r8
                                            \override Dots.staff-position = #2
                                            \once \override Slur.positions = #'(-30 . -30)
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                a
                                                \tweak style #'harmonic
                                                bf
                                            >16
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                cqf'
                                                \tweak style #'harmonic
                                                df'
                                            >16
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
                                                    gqs
                                                    \tweak style #'harmonic
                                                    a
                                                >16
                                                )
                                            }
                                            r8
                                            \override Dots.staff-position = #2
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                a
                                                \tweak style #'harmonic
                                                bf
                                            >8
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            ]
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
                                                a
                                                \tweak style #'harmonic
                                                bf
                                            >16
                                            [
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
                                                cqf'
                                                \tweak style #'harmonic
                                                df'
                                            >16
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
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                cqf'
                                                \tweak style #'harmonic
                                                df'
                                            >8
                                            ]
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
                                                    gqs
                                                    \tweak style #'harmonic
                                                    a
                                                >16
                                                )
                                            }
                                            r4.
                                            \once \override Voice.TupletBracket.padding = #4.5
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    bf
                                                    \tweak style #'harmonic
                                                    c'
                                                >16..
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                - \tweak padding #13
                                                - \abjad-dashed-line-with-hook
                                                - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { 1/2 CLT } \hspace #0.5 }
                                                - \tweak bound-details.right.padding -2
                                                \startTextSpanTwo
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    c'
                                                    \tweak style #'harmonic
                                                    dqs'
                                                >8
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                ~
                                                \set stemLeftBeamCount = 3
                                                \set stemRightBeamCount = 1
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    c'
                                                    \tweak style #'harmonic
                                                    dqs'
                                                >32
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
                                                        f'
                                                        \tweak style #'harmonic
                                                        gqf'
                                                    >16
                                                    )
                                                }
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 7/6
                                                {
                                                    \set stemLeftBeamCount = 1
                                                    \set stemRightBeamCount = 3
                                                    r32
                                                    \override Dots.staff-position = #2
                                                    <
                                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                        \tweak Accidental.font-size #-2.5
                                                        \tweak color #(x11-color 'LightSlateBlue)
                                                        \tweak font-size #-2.5
                                                        \tweak style #'harmonic
                                                        f'
                                                        \tweak style #'harmonic
                                                        gqf'
                                                    >32
                                                        _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                    (
                                                    - \abjad-zero-padding-glissando
                                                    \glissando
                                                    <
                                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                        \tweak Accidental.font-size #-2.5
                                                        \tweak color #(x11-color 'LightSlateBlue)
                                                        \tweak font-size #-2.5
                                                        \tweak style #'harmonic
                                                        as'
                                                        \tweak style #'harmonic
                                                        b'
                                                    >32
                                                    ]
                                                    - \abjad-zero-padding-glissando
                                                    \glissando
                                                }
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    gqs'
                                                    \tweak style #'harmonic
                                                    a'
                                                >8
                                                [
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
                                                    gqs'
                                                    \tweak style #'harmonic
                                                    a'
                                                >32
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
                                                    b'
                                                    \tweak style #'harmonic
                                                    cqs''
                                                >16..
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    aqs'
                                                    \tweak style #'harmonic
                                                    bf'
                                                >16..
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/6
                                            {
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    c''
                                                    \tweak style #'harmonic
                                                    df''
                                                >8..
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
                                                        bqs'
                                                        \tweak style #'harmonic
                                                        c''
                                                    >16
                                                    )
                                                }
                                                r8..
                                                \override Dots.staff-position = #2
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    ef''
                                                    \tweak style #'harmonic
                                                    f''
                                                >4
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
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
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    ef''
                                                    \tweak style #'harmonic
                                                    f''
                                                >16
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
                                                        aqf''
                                                        \tweak style #'harmonic
                                                        bf''
                                                    >16
                                                    )
                                                    \stopTextSpanOne
                                                    \stopTextSpanTwo
                                                }
                                            }
                                        }
                                        \context Voice = "ricochet 2 upper voice"
                                        {
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \voiceOne
                                                \override Voice.TupletNumber.stencil = ##f
                                                \override Voice.TupletBracket.stencil = ##f
                                                \override Voice.Rest.transparent = ##t
                                                \override Voice.Accidental.stencil = ##f
                                                \override Voice.NoteHead.transparent = ##t
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                \override Voice.Dots.stencil = ##f
                                                \override Voice.Flag.stencil = ##f
                                                \once \override Beam.grow-direction = #right
                                                d'''64 * 13/16
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                d'''64 * 13/16
                                                d'''64 * 11/16
                                                d'''64 * 11/16
                                                ]
                                            }
                                            s1 * 3/64
                                            r32
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 9/8
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    d'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    d'''64 * 21/16
                                                    d'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                            }
                                            r32.
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 9/8
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    eqf'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    eqf'''64 * 21/16
                                                    eqf'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                            }
                                            r32.
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                eqf'''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                eqf'''64 * 21/16
                                                eqf'''64 * 13/16
                                                ]
                                            }
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/16
                                            r16
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/4
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    eqf'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    eqf'''64 * 21/16
                                                    eqf'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/32
                                                s1 * 3/32
                                                r16
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/4
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    cqs'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    cqs'''64 * 21/16
                                                    cqs'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/32
                                                s1 * 3/32
                                                r16
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                a64 * 13/16
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                a64 * 13/16
                                                a64 * 11/16
                                                a64 * 11/16
                                                ]
                                            }
                                            s1 * 3/64
                                            r32
                                            r16
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                a64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                a64 * 21/16
                                                a64 * 13/16
                                                ]
                                            }
                                            s1 * 3/64
                                            s1 * 1/64
                                            s1 * 1/16
                                            s1 * 1/32
                                            r16.
                                            r8
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                bf64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                bf64 * 21/16
                                                bf64 * 13/16
                                                ]
                                            }
                                            s1 * 1/16
                                            r8
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                bf64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                bf64 * 21/16
                                                bf64 * 13/16
                                                ]
                                            }
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/8
                                            r4.
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    c'64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    c'64 * 21/16
                                                    c'64 * 13/16
                                                    ]
                                                }
                                                s1 * 3/64
                                                s1 * 1/8
                                                s1 * 1/32
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 7/6
                                                {
                                                    r32
                                                    \tweak text #tuplet-number::calc-fraction-text
                                                    \times 1/1
                                                    {
                                                        \my-hack-slash
                                                        \once \override NoteHead.X-extent = #'(0 . 0)
                                                        \once \override Beam.grow-direction = #right
                                                        gqf'64 * 15/16
                                                        ^ \markup { \fontsize #-1 { balz. } }
                                                        [
                                                        gqf'64 * 11/16
                                                        gqf'64 * 3/8
                                                        ]
                                                    }
                                                    s1 * 1/32
                                                }
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                s1 * 1/8
                                                s1 * 1/32
                                                s1 * 7/64
                                                s1 * 7/64
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/6
                                            {
                                                s1 * 7/32
                                                r8..
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    f''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    f''64 * 21/16
                                                    f''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/4
                                            }
                                        }
                                    >>
                                    \oneVoice
                                }
                            }
                        }
                        \tag #'voice11
                        {
                            \context Staff = "viola staff"
                            {
                                \context Voice = "viola voice"
                                {
                                    \staff-line-count 1
                                      %! +SCORE
                                    \override Staff.BarLine.bar-extent = #'(-0.01 . 0.01)
                                    \override Staff.Clef.stencil = ##f
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Viola }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vla. }
                                    \clef "percussion"
                                    \tweak style #'cross
                                    c'16
                                    :128
                                    - \tweak padding #3.25
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { CLB on the bridge } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -1
                                    \startTextSpan
                                    r16
                                    r8
                                    \tweak style #'cross
                                    c'16
                                    :128
                                    r16
                                    r8
                                    r16
                                    \tweak style #'cross
                                    c'16
                                    :128
                                    r4
                                    \tweak style #'cross
                                    c'16
                                    :128
                                    r16
                                    \tweak style #'cross
                                    c'16
                                    :128
                                    r16
                                    r16
                                    \afterGrace
                                    \tweak style #'cross
                                    c'16
                                    :128
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        \stopTextSpan
                                    }
                                    r8
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/5
                                    {
                                        \staff-line-count 5
                                        \big-half-harmonic
                                          %! +SCORE
                                        \revert Staff.BarLine.bar-extent
                                        \revert Staff.Clef.stencil
                                        \clef "alto"
                                        cqs32.
                                        \pp
                                        ^ \punta-to-talon
                                        _ \markup 0
                                        [
                                        (
                                        - \tweak padding #13.25
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { MST } \hspace #0.5 }
                                        - \tweak bound-details.right.padding 2
                                        \startTextSpan
                                        \big-half-harmonic
                                        \set stemLeftBeamCount = 3
                                        \set stemRightBeamCount = 1
                                        bf32.
                                        _ \markup 1
                                        )
                                        \override Staff.TupletBracket.padding = #3.5
                                        \times 2/3
                                        {
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            r32
                                            _ \markup 2
                                            \big-half-harmonic
                                            bqf32
                                            - \tweak padding #0.75
                                            ^ \talon-to-punta
                                            _ \markup 3
                                            (
                                            \big-half-harmonic
                                            c'32
                                            _ \markup 4
                                            ]
                                        }
                                    }
                                    \revert Staff.TupletBracket.padding
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/5
                                    {
                                        \big-half-harmonic
                                        b32.
                                        _ \markup 5
                                        [
                                        \big-half-harmonic
                                        bf16
                                        _ \markup 6
                                        \big-half-harmonic
                                        c'32.
                                        _ \markup 7
                                        ]
                                    }
                                    \override Staff.TupletBracket.padding = #3.5
                                    \times 4/5
                                    {
                                        \big-half-harmonic
                                        bqf8
                                        _ \markup 8
                                        )
                                        [
                                        r16.
                                        _ \markup 9
                                        \big-half-harmonic
                                        dqf16.
                                        ^ \punta-to-talon
                                        _ \markup 10
                                        ]
                                        (
                                    }
                                    \revert Staff.TupletBracket.padding
                                    \times 4/5
                                    {
                                        \times 2/3
                                        {
                                            \big-half-harmonic
                                            a16
                                            _ \markup 11
                                            [
                                            \big-half-harmonic
                                            cs'16
                                            _ \markup 12
                                            \big-half-harmonic
                                            af'16
                                            _ \markup 13
                                        }
                                        \big-half-harmonic
                                        ef'8.
                                        _ \markup 14
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/5
                                    {
                                        \big-half-harmonic
                                        gqs'8.
                                        _ \markup 15
                                        )
                                        r8
                                        _ \markup 16
                                        \stopTextSpan
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 6/5
                                    {
                                        cs''8.
                                        _ \markup 17
                                        [
                                        aqs'8
                                        _ \markup 18
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        dqs''16..
                                        _ \markup 19
                                        [
                                        (
                                        \set stemLeftBeamCount = 2
                                        \set stemRightBeamCount = 1
                                        gqs''16..
                                        _ \markup 20
                                        )
                                        \tweak text #tuplet-number::calc-fraction-text
                                        \times 5/6
                                        {
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 2
                                            r16
                                            _ \markup 21
                                            eqs''16
                                            _ \markup 22
                                            (
                                            f''16
                                            _ \markup 23
                                            ]
                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 14/12
                                    {
                                        dqs''16..
                                        _ \markup 24
                                        )
                                        [
                                        g''8
                                        _ \markup 25
                                        (
                                        ~
                                        g''32
                                        _ \markup 26
                                        ef''16..
                                        _ \markup 27
                                        ]
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/6
                                    {
                                        f''4
                                        _ \markup 28
                                        ~
                                        f''16
                                        _ \markup 29
                                        )
                                        r8..
                                        _ \markup 30
                                        e'''8..
                                        _ \markup 31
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
                                    <<
                                        \context Voice = "ricochet 3 lower voice"
                                        {
                                            \override Dots.staff-position = #2
                                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Violoncello }
                                              %! +SCORE
                                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vc. }
                                            \voiceTwo
                                            \override Voice.TupletBracket.direction = #UP
                                            \override Voice.TupletBracket.outside-staff-priority = #500
                                            \clef "treble"
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                a''
                                                \tweak style #'harmonic
                                                b''
                                            >16
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                b''
                                                \tweak style #'harmonic
                                                cqs'''
                                            >16
                                            ]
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
                                                    a''
                                                    \tweak style #'harmonic
                                                    b''
                                                >16
                                                )
                                            }
                                            r16
                                            [
                                            \override Dots.staff-position = #2
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                a''
                                                \tweak style #'harmonic
                                                b''
                                            >16
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            ]
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                b''
                                                \tweak style #'harmonic
                                                cqs'''
                                            >16
                                            [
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
                                                    a''
                                                    \tweak style #'harmonic
                                                    b''
                                                >16
                                                )
                                            }
                                            r16
                                            ]
                                            \times 2/3
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    b''
                                                    \tweak style #'harmonic
                                                    cqs'''
                                                >16
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    cs'''
                                                    \tweak style #'harmonic
                                                    d'''
                                                >16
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
                                                        b''
                                                        \tweak style #'harmonic
                                                        cqs'''
                                                    >16
                                                    )
                                                }
                                                r16
                                                ]
                                            }
                                            \times 2/3
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    b''
                                                    \tweak style #'harmonic
                                                    cqs'''
                                                >16
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    cs'''
                                                    \tweak style #'harmonic
                                                    d'''
                                                >16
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
                                                        b''
                                                        \tweak style #'harmonic
                                                        cqs'''
                                                    >16
                                                    )
                                                }
                                                r16
                                                ]
                                            }
                                            \times 2/3
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    b''
                                                    \tweak style #'harmonic
                                                    cqs'''
                                                >16
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    cs'''
                                                    \tweak style #'harmonic
                                                    d'''
                                                >16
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
                                                        b''
                                                        \tweak style #'harmonic
                                                        cqs'''
                                                    >16
                                                    )
                                                }
                                                r16
                                                ]
                                            }
                                            \times 2/3
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    b''
                                                    \tweak style #'harmonic
                                                    cqs'''
                                                >16
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    cs'''
                                                    \tweak style #'harmonic
                                                    d'''
                                                >16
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
                                                        b''
                                                        \tweak style #'harmonic
                                                        cqs'''
                                                    >16
                                                    )
                                                }
                                                r16
                                                ]
                                            }
                                            \times 2/3
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    b''
                                                    \tweak style #'harmonic
                                                    cqs'''
                                                >16
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    cs'''
                                                    \tweak style #'harmonic
                                                    d'''
                                                >16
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
                                                        b''
                                                        \tweak style #'harmonic
                                                        cqs'''
                                                    >16
                                                    )
                                                }
                                                r16
                                                ]
                                            }
                                            \override Dots.staff-position = #2
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                a''
                                                \tweak style #'harmonic
                                                bf''
                                            >16
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                bqf''
                                                \tweak style #'harmonic
                                                c'''
                                            >16
                                            ]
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
                                                    a''
                                                    \tweak style #'harmonic
                                                    bf''
                                                >16
                                                )
                                            }
                                            r16
                                            [
                                            \override Dots.staff-position = #2
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                a''
                                                \tweak style #'harmonic
                                                bf''
                                            >16
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            ]
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                bqf''
                                                \tweak style #'harmonic
                                                c'''
                                            >16
                                            [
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
                                                    a''
                                                    \tweak style #'harmonic
                                                    bf''
                                                >16
                                                )
                                            }
                                            r16
                                            ]
                                            \override Dots.staff-position = #2
                                            \once \override Slur.positions = #'(-30 . -30)
                                            \clef "bass"
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                cqs,
                                                \tweak style #'harmonic
                                                d,
                                            >8
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            - \tweak padding #7.5
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { IV } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -2
                                            \startTextSpanOne
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                d,
                                                \tweak style #'harmonic
                                                ef,
                                            >8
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
                                                    d,
                                                >16
                                                )
                                            }
                                            r8
                                            ]
                                            \times 2/3
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    cqs,
                                                    \tweak style #'harmonic
                                                    d,
                                                >8
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    d,
                                                    \tweak style #'harmonic
                                                    ef,
                                                >8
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
                                                        d,
                                                    >16
                                                    )
                                                }
                                                r8
                                                ]
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/6
                                            {
                                                \override Dots.staff-position = #2
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    ef,
                                                    \tweak style #'harmonic
                                                    f,
                                                >4
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    a,
                                                    \tweak style #'harmonic
                                                    bqf,
                                                >4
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
                                                        ef,
                                                        \tweak style #'harmonic
                                                        f,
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
                                                ef,
                                                \tweak style #'harmonic
                                                f,
                                            >8
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                a,
                                                \tweak style #'harmonic
                                                bqf,
                                            >8
                                            ]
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
                                                    ef,
                                                    \tweak style #'harmonic
                                                    f,
                                                >16
                                                )
                                            }
                                            r8
                                            \once \override Voice.TupletBracket.padding = #7
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    gs,
                                                    \tweak style #'harmonic
                                                    a,
                                                >16..
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                - \tweak padding #14.5
                                                - \abjad-dashed-line-with-hook
                                                - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { 1/2 CLT } \hspace #0.5 }
                                                - \tweak bound-details.right.padding -2
                                                \startTextSpanTwo
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    aqs,
                                                    \tweak style #'harmonic
                                                    b,
                                                >16..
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
                                                        e
                                                        \tweak style #'harmonic
                                                        f
                                                    >16
                                                    )
                                                }
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 5/6
                                                {
                                                    \set stemLeftBeamCount = 1
                                                    \set stemRightBeamCount = 2
                                                    r16
                                                    \override Dots.staff-position = #2
                                                    <
                                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                        \tweak Accidental.font-size #-2.5
                                                        \tweak color #(x11-color 'LightSlateBlue)
                                                        \tweak font-size #-2.5
                                                        \tweak style #'harmonic
                                                        fs
                                                        \tweak style #'harmonic
                                                        g
                                                    >16
                                                        _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                    (
                                                    - \abjad-zero-padding-glissando
                                                    \glissando
                                                    <
                                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                        \tweak Accidental.font-size #-2.5
                                                        \tweak color #(x11-color 'LightSlateBlue)
                                                        \tweak font-size #-2.5
                                                        \tweak style #'harmonic
                                                        gs
                                                        \tweak style #'harmonic
                                                        bf
                                                    >16
                                                    ]
                                                    - \abjad-zero-padding-glissando
                                                    \glissando
                                                }
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    gs
                                                    \tweak style #'harmonic
                                                    a
                                                >16..
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    bqs
                                                    \tweak style #'harmonic
                                                    c'
                                                >8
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
                                                    bqs
                                                    \tweak style #'harmonic
                                                    c'
                                                >32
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
                                                    a
                                                    \tweak style #'harmonic
                                                    b
                                                >16..
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/6
                                            {
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    c'
                                                    \tweak style #'harmonic
                                                    dqf'
                                                >4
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
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    c'
                                                    \tweak style #'harmonic
                                                    dqf'
                                                >16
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
                                                        b
                                                        \tweak style #'harmonic
                                                        cqs'
                                                    >16
                                                    )
                                                }
                                                r8..
                                                \override Dots.staff-position = #2
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    eqf'
                                                    \tweak style #'harmonic
                                                    f'
                                                >8..
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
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
                                                        af'
                                                        \tweak style #'harmonic
                                                        bf'
                                                    >16
                                                    )
                                                    \stopTextSpanOne
                                                    \stopTextSpanTwo
                                                }
                                            }
                                        }
                                        \context Voice = "ricochet 3 upper voice"
                                        {
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \voiceOne
                                                \override Voice.TupletNumber.stencil = ##f
                                                \override Voice.TupletBracket.stencil = ##f
                                                \override Voice.Rest.transparent = ##t
                                                \override Voice.Accidental.stencil = ##f
                                                \override Voice.NoteHead.transparent = ##t
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                \override Voice.Dots.stencil = ##f
                                                \override Voice.Flag.stencil = ##f
                                                \once \override Beam.grow-direction = #right
                                                b''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                b''64 * 21/16
                                                b''64 * 13/16
                                                ]
                                            }
                                            s1 * 1/16
                                            r16
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                b''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                b''64 * 21/16
                                                b''64 * 13/16
                                                ]
                                            }
                                            s1 * 1/16
                                            r16
                                            \times 2/3
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    cqs'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    cqs'''64 * 21/16
                                                    cqs'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                                r16
                                            }
                                            \times 2/3
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    cqs'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    cqs'''64 * 21/16
                                                    cqs'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                                r16
                                            }
                                            \times 2/3
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    cqs'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    cqs'''64 * 21/16
                                                    cqs'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                                r16
                                            }
                                            \times 2/3
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    cqs'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    cqs'''64 * 21/16
                                                    cqs'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                                r16
                                            }
                                            \times 2/3
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    cqs'''64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    cqs'''64 * 21/16
                                                    cqs'''64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                                r16
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                bf''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                bf''64 * 21/16
                                                bf''64 * 13/16
                                                ]
                                            }
                                            s1 * 1/16
                                            r16
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                bf''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                bf''64 * 21/16
                                                bf''64 * 13/16
                                                ]
                                            }
                                            s1 * 1/16
                                            r16
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                d,64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                d,64 * 21/16
                                                d,64 * 13/16
                                                ]
                                            }
                                            s1 * 1/16
                                            s1 * 1/8
                                            r8
                                            \times 2/3
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    d,64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    d,64 * 21/16
                                                    d,64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                                s1 * 1/8
                                                r8
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/6
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    f,64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    f,64 * 21/16
                                                    f,64 * 13/16
                                                    ]
                                                }
                                                s1 * 3/16
                                                s1 * 1/4
                                                r4
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                f,64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                f,64 * 21/16
                                                f,64 * 13/16
                                                ]
                                            }
                                            s1 * 1/16
                                            s1 * 1/8
                                            r8
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    a,64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    a,64 * 21/16
                                                    a,64 * 13/16
                                                    ]
                                                }
                                                s1 * 3/64
                                                s1 * 7/64
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 5/6
                                                {
                                                    r16
                                                    \tweak text #tuplet-number::calc-fraction-text
                                                    \times 1/1
                                                    {
                                                        \my-hack-slash
                                                        \once \override NoteHead.X-extent = #'(0 . 0)
                                                        \once \override Beam.grow-direction = #right
                                                        g64 * 15/8
                                                        ^ \markup { \fontsize #-1 { balz. } }
                                                        [
                                                        g64 * 21/16
                                                        g64 * 13/16
                                                        ]
                                                    }
                                                    s1 * 1/16
                                                }
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                s1 * 7/64
                                                s1 * 1/8
                                                s1 * 1/32
                                                s1 * 7/64
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/6
                                            {
                                                s1 * 1/4
                                                s1 * 1/16
                                                r8..
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    f'64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    f'64 * 21/16
                                                    f'64 * 13/16
                                                    ]
                                                }
                                                s1 * 5/32
                                            }
                                        }
                                    >>
                                    \oneVoice
                                }
                            }
                        }
                        \tag #'voice13
                        {
                            \context Staff = "contrabass staff"
                            {
                                \context Voice = "contrabass voice"
                                {
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 8/7
                                    {
                                        \big-half-harmonic
                                        \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Contrabass }
                                          %! +SCORE
                                        \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Cb. }
                                        \clef "bass"
                                        gqs16
                                        - \tweak padding #0.75
                                        ^ \talon-to-punta
                                        [
                                        - \tweak padding #7
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { MST } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -2
                                        \startTextSpan
                                        ~
                                        \big-half-harmonic
                                        \set stemLeftBeamCount = 4
                                        \set stemRightBeamCount = 2
                                        gqs64
                                        \big-half-harmonic
                                        b16
                                        ^ \punta-to-talon
                                        ^ (
                                        ~
                                        \big-half-harmonic
                                        \set stemLeftBeamCount = 4
                                        \set stemRightBeamCount = 1
                                        b64
                                        \times 2/3
                                        {
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            r32
                                            \big-half-harmonic
                                            fqs32
                                            \big-half-harmonic
                                            cs32
                                            )
                                            \stopTextSpan
                                            ]
                                        }
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/7
                                    {
                                        fs,8
                                        - \accent
                                        - \tweak padding #0.75
                                        ^ \talon-to-punta
                                        \mf
                                        [
                                        - \tweak padding #11.25
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { IV } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -2
                                        \startTextSpanOne
                                        b,8
                                        - \accent
                                        ^ \punta-to-talon
                                        ~
                                        \set stemLeftBeamCount = 3
                                        \set stemRightBeamCount = 1
                                        b,32
                                        g,8
                                        - \accent
                                        - \tweak padding #0.75
                                        ^ \talon-to-punta
                                        ~
                                        g,32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 5/7
                                    {
                                        bqs,8
                                        - \accent
                                        ^ \punta-to-talon
                                        ~
                                        bqs,32
                                        \stopTextSpanOne
                                        ]
                                        r8
                                        r32
                                        \big-half-harmonic
                                        aqf8
                                        - \tweak padding #0.75
                                        ^ \talon-to-punta
                                        \pp
                                        [
                                        - \tweak padding #11.25
                                        - \abjad-solid-line-with-arrow
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { MST } \hspace #0.5 }
                                        - \tweak bound-details.right.padding 1.5
                                        \startTextSpanTwo
                                    }
                                    \big-half-harmonic
                                    bf32.
                                    ^ \punta-to-talon
                                    ^ (
                                    \big-half-harmonic
                                    af32.
                                    \big-half-harmonic
                                    \set stemLeftBeamCount = 3
                                    \set stemRightBeamCount = 1
                                    a32
                                    )
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \big-half-harmonic
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 2
                                        bf16
                                        - \tweak padding #0.75
                                        ^ \talon-to-punta
                                        ^ (
                                        \big-half-harmonic
                                        aqf16.
                                        )
                                        ]
                                        r16.
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        \big-half-harmonic
                                        af16.
                                        ^ \punta-to-talon
                                        [
                                        ^ (
                                        \big-half-harmonic
                                        \set stemLeftBeamCount = 3
                                        \set stemRightBeamCount = 2
                                        bqf32
                                        )
                                        \big-half-harmonic
                                        \set stemLeftBeamCount = 2
                                        \set stemRightBeamCount = 3
                                        bqf32
                                        - \tweak padding #0.75
                                        ^ \talon-to-punta
                                        \stopTextSpanTwo
                                        - \tweak padding #11.25
                                        - \abjad-dashed-line-with-hook
                                        - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { MSP } \hspace #0.5 }
                                        - \tweak bound-details.right.padding -2
                                        \startTextSpanTwo
                                        ^ (
                                        \big-half-harmonic
                                        aqf32
                                        \big-half-harmonic
                                        cqs'16
                                        )
                                        \stopTextSpanTwo
                                        ]
                                    }
                                    <<
                                        \context Voice = "ricochet 1 lower voice"
                                        {
                                            \override Dots.staff-position = #2
                                            \voiceTwo
                                            \override Voice.TupletBracket.direction = #UP
                                            \override Voice.TupletBracket.outside-staff-priority = #500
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
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                            [
                                            (
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            - \tweak padding #7.5
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { IV } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -2
                                            \startTextSpanOne
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                fs,
                                                \tweak style #'harmonic
                                                g,
                                            >16
                                            ]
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
                                                    eqs,
                                                    \tweak style #'harmonic
                                                    f,
                                                >16
                                                )
                                            }
                                            r16
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 7/6
                                            {
                                                \override Dots.staff-position = #2
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    eqs,
                                                    \tweak style #'harmonic
                                                    f,
                                                >8
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    fs,
                                                    \tweak style #'harmonic
                                                    g,
                                                >8
                                                ]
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
                                                        eqs,
                                                        \tweak style #'harmonic
                                                        f,
                                                    >16
                                                    )
                                                }
                                                r8
                                            }
                                            \times 2/3
                                            {
                                                \override Dots.staff-position = #2
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    fs,
                                                    \tweak style #'harmonic
                                                    g,
                                                >8
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    b,
                                                    \tweak style #'harmonic
                                                    cqs
                                                >8
                                                ]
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
                                                        fs,
                                                        \tweak style #'harmonic
                                                        g,
                                                    >16
                                                    )
                                                }
                                                r8
                                            }
                                            \override Dots.staff-position = #2
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                fs,
                                                \tweak style #'harmonic
                                                g,
                                            >8
                                                _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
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
                                                fs,
                                                \tweak style #'harmonic
                                                g,
                                            >8
                                            [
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
                                                b,
                                                \tweak style #'harmonic
                                                cqs
                                            >8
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
                                            \afterGrace
                                            <
                                                \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                \tweak Accidental.font-size #-2.5
                                                \tweak color #(x11-color 'LightSlateBlue)
                                                \tweak font-size #-2.5
                                                \tweak style #'harmonic
                                                b,
                                                \tweak style #'harmonic
                                                cqs
                                            >8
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
                                                    fs,
                                                    \tweak style #'harmonic
                                                    g,
                                                >16
                                                )
                                            }
                                            r4
                                            \once \override Voice.TupletBracket.padding = #6.5
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                \override Dots.staff-position = #2
                                                \once \override Slur.positions = #'(-30 . -30)
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    g,
                                                    \tweak style #'harmonic
                                                    aqf,
                                                >8
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                [
                                                (
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                - \tweak padding #13.5
                                                - \abjad-dashed-line-with-hook
                                                - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { 1/2 CLT } \hspace #0.5 }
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
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    g,
                                                    \tweak style #'harmonic
                                                    aqf,
                                                >32
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    a,
                                                    \tweak style #'harmonic
                                                    bf,
                                                >16..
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
                                                        dqs
                                                        \tweak style #'harmonic
                                                        e
                                                    >16
                                                    )
                                                }
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 7/6
                                                {
                                                    \set stemLeftBeamCount = 1
                                                    \set stemRightBeamCount = 3
                                                    r32
                                                    \override Dots.staff-position = #2
                                                    <
                                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                        \tweak Accidental.font-size #-2.5
                                                        \tweak color #(x11-color 'LightSlateBlue)
                                                        \tweak font-size #-2.5
                                                        \tweak style #'harmonic
                                                        e
                                                        \tweak style #'harmonic
                                                        fqs
                                                    >32
                                                        _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
                                                    (
                                                    - \abjad-zero-padding-glissando
                                                    \glissando
                                                    <
                                                        \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                        \tweak Accidental.font-size #-2.5
                                                        \tweak color #(x11-color 'LightSlateBlue)
                                                        \tweak font-size #-2.5
                                                        \tweak style #'harmonic
                                                        fs
                                                        \tweak style #'harmonic
                                                        gs
                                                    >32
                                                    ]
                                                    - \abjad-zero-padding-glissando
                                                    \glissando
                                                }
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    eqs
                                                    \tweak style #'harmonic
                                                    fs
                                                >16..
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    gs
                                                    \tweak style #'harmonic
                                                    a
                                                >16..
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    fs
                                                    \tweak style #'harmonic
                                                    g
                                                >8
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
                                                    fs
                                                    \tweak style #'harmonic
                                                    g
                                                >32
                                                ]
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/6
                                            {
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    bqf
                                                    \tweak style #'harmonic
                                                    c'
                                                >8..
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
                                                        a
                                                        \tweak style #'harmonic
                                                        bqf
                                                    >16
                                                    )
                                                }
                                                r4
                                                r16
                                                \override Dots.staff-position = #2
                                                \afterGrace
                                                <
                                                    \tweak Accidental.color #(x11-color 'LightSlateBlue)
                                                    \tweak Accidental.font-size #-2.5
                                                    \tweak color #(x11-color 'LightSlateBlue)
                                                    \tweak font-size #-2.5
                                                    \tweak style #'harmonic
                                                    cqs'
                                                    \tweak style #'harmonic
                                                    d'
                                                >8..
                                                    _ #(make-dynamic-script (markup #:whiteout #:italic "mfp"))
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
                                                        fs'
                                                        \tweak style #'harmonic
                                                        g'
                                                    >16
                                                    )
                                                    \stopTextSpanOne
                                                    \stopTextSpanTwo
                                                }
                                            }
                                        }
                                        \context Voice = "ricochet 1 upper voice"
                                        {
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \voiceOne
                                                \override Voice.TupletNumber.stencil = ##f
                                                \override Voice.TupletBracket.stencil = ##f
                                                \override Voice.Rest.transparent = ##t
                                                \override Voice.Accidental.stencil = ##f
                                                \override Voice.NoteHead.transparent = ##t
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                \override Voice.Dots.stencil = ##f
                                                \override Voice.Flag.stencil = ##f
                                                \once \override Beam.grow-direction = #right
                                                f,64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                f,64 * 21/16
                                                f,64 * 13/16
                                                ]
                                            }
                                            s1 * 1/16
                                            r16
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 7/6
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    f,64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    f,64 * 21/16
                                                    f,64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                                s1 * 1/8
                                                r8
                                            }
                                            \times 2/3
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    g,64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    g,64 * 21/16
                                                    g,64 * 13/16
                                                    ]
                                                }
                                                s1 * 1/16
                                                s1 * 1/8
                                                r8
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                g,64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                g,64 * 21/16
                                                g,64 * 13/16
                                                ]
                                            }
                                            s1 * 3/16
                                            s1 * 1/8
                                            s1 * 1/8
                                            r4
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    aqf,64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    aqf,64 * 21/16
                                                    aqf,64 * 13/16
                                                    ]
                                                }
                                                s1 * 3/32
                                                s1 * 7/64
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 7/6
                                                {
                                                    r32
                                                    \tweak text #tuplet-number::calc-fraction-text
                                                    \times 1/1
                                                    {
                                                        \my-hack-slash
                                                        \once \override NoteHead.X-extent = #'(0 . 0)
                                                        \once \override Beam.grow-direction = #right
                                                        fqs64 * 15/16
                                                        ^ \markup { \fontsize #-1 { balz. } }
                                                        [
                                                        fqs64 * 11/16
                                                        fqs64 * 3/8
                                                        ]
                                                    }
                                                    s1 * 1/32
                                                }
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 14/12
                                            {
                                                s1 * 7/64
                                                s1 * 7/64
                                                s1 * 1/8
                                                s1 * 1/32
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 5/6
                                            {
                                                s1 * 7/32
                                                r4
                                                r16
                                                \tweak text #tuplet-number::calc-fraction-text
                                                \times 1/1
                                                {
                                                    \my-hack-slash
                                                    \once \override NoteHead.X-extent = #'(0 . 0)
                                                    \once \override Beam.grow-direction = #right
                                                    d'64 * 15/8
                                                    ^ \markup { \fontsize #-1 { balz. } }
                                                    [
                                                    d'64 * 21/16
                                                    d'64 * 13/16
                                                    ]
                                                }
                                                s1 * 5/32
                                            }
                                        }
                                    >>
                                    \oneVoice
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
