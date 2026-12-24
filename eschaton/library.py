import abjad
import baca
import evans
import trinton
from abjadext import rmakers
import itertools
import numpy
import eschaton
import random
import statistics
from sympy import combinatorics

# score


def eschaton_score(time_signatures):
    score = trinton.make_empty_score(
        instruments=[
            abjad.AltoFlute(),
            abjad.Oboe(),
            abjad.BassClarinet(),
            abjad.Percussion(),
            abjad.Percussion(),
            abjad.Guitar(),
            abjad.Harp(),
            abjad.Piano(),
            abjad.Piano(),
            abjad.Violin(),
            abjad.Viola(),
            abjad.Cello(),
            abjad.Contrabass(),
        ],
        groups=[
            3,
            2,
            1,
            1,
            2,
            4,
        ],
        inner_staff=["GrandStaff" for _ in range(0, 7)],
        time_signatures=time_signatures,
        filler=abjad.Rest,
    )

    return score


# immutables


def return_dynamic_sequence(index, effort_dynamics=False):
    if effort_dynamics is True:
        string_list = ['"p"', '"mf"', '"f"', '"mp"', '"p"', '"pp"', '"p"', '"mf"']
    else:
        string_list = ["p", "mf", "f", "mp", "p", "pp", "p", "mf"]

    dynamic_list = [abjad.Dynamic(_) for _ in string_list]

    dynamic_list = trinton.rotated_sequence(dynamic_list, index % len(dynamic_list))

    dynamic_list = itertools.cycle(dynamic_list)

    return dynamic_list


# markups

all_instrument_names = [
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Flute }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Oboe }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Bass Clarinet }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Percussion I }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Percussion II }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Guitar }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Harp }'
        ),
    ),
    abjad.InstrumentName(
        context="GrandStaff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Piano }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Violin }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Viola }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Violoncello }'
        ),
    ),
    abjad.InstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book") { Contrabass }'
        ),
    ),
]

all_short_instrument_names = [
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Fl. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Ob. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Bcl. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Perc. I }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Perc. II }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Guit. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Hp. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="GrandStaff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Pno. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Vn. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Vla. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Vc. }'
        ),
    ),
    abjad.ShortInstrumentName(
        context="Staff",
        markup=abjad.Markup(
            '\markup \\fontsize #2 \override #\'(font-name . "Bodoni72 Book Italic") { Cb. }'
        ),
    ),
]


def write_instrument_names(score):
    for voice_name, markup in zip(
        [
            "altoflute voice",
            "oboe voice",
            "bassclarinet voice",
            "percussion 1 voice",
            "percussion 2 voice",
            "guitar voice",
            "harp voice",
            "piano 1 voice",
            "violin voice",
            "viola voice",
            "cello voice",
            "contrabass voice",
        ],
        all_instrument_names,
    ):
        trinton.attach(
            voice=score[voice_name],
            leaves=[0],
            attachment=markup,
        )


def write_short_instrument_names(score):
    for voice_name, markup in zip(
        [
            "altoflute voice",
            "oboe voice",
            "bassclarinet voice",
            "percussion 1 voice",
            "percussion 2 voice",
            "guitar voice",
            "harp voice",
            "piano 1 voice",
            "violin voice",
            "viola voice",
            "cello voice",
            "contrabass voice",
        ],
        all_short_instrument_names,
    ):
        trinton.attach(
            voice=score[voice_name],
            leaves=[0],
            attachment=markup,
            tag=abjad.Tag("+SCORE"),
        )


# beautification


# notation tools


def fingering_trills(
    selector=trinton.select_leaves_by_index([0, -1], pitched=True, grace=False),
    right_padding=None,
    bound_details=None,
):
    def trills(argument):
        selections = selector(argument)

        it = iter(selections)
        tups = [*zip(it, it)]

        start_trill = abjad.StartTrillSpan(pitch=abjad.NamedPitch("bqs''"))

        if right_padding is not None:
            start_trill = abjad.bundle(
                start_trill, rf"- \tweak bound-details.right.padding #{right_padding}"
            )

        if bound_details is not None:
            start_trill = abjad.bundle(
                start_trill,
                r"- \tweak Y-extent ##f",
                rf"""- \tweak bound-details.left.Y #{bound_details[0]}""",
                rf"""- \tweak bound-details.right.Y #{bound_details[-1]}""",
            )

        stop_trill = abjad.StopTrillSpan()

        for tup in tups:
            trill_head_overrides = abjad.LilyPondLiteral(
                [
                    # r"\once \override TrillPitchHead.Accidental.stencil = ##f",
                    r"\once \override TrillPitchHead.stencil = #ly:text-interface::print",
                    r"""\once \override TrillPitchHead.text = \markup {
                        \fontsize #-1.75
                        {
                            \combine
                            \musicglyph "noteheads.s0harmonic"
                            \raise #-2 \musicglyph "noteheads.s0harmonic"
                        }
                    }""",
                    r"\once \override TrillPitchAccidental.stencil = #ly:text-interface::print",
                    r"""\once \override TrillPitchAccidental.text = \markup {
                        \fontsize #-1.75
                        {
                            \combine
                            \accidental #1/4
                            \raise #-2 \accidental #1/4
                        }
                    }""",
                    r"""\once \override TrillSpanner.bound-details.left.text = \markup {
                        \hspace #-2
                        \override #'(size . .4)
                        \woodwind-diagram #'oboe #'((cc . (oneRT1h two three four five)) (lh . ()) (rh . ()))

                        \hspace #1.5

                        \override #'(font-name . "ekmelos")
                        \override #'(font-size . 6)
                        \raise #3
                        {
                            \char ##xe222
                        }

                        \override #'(size . .4)
                        \raise #-1.5 \woodwind-diagram #'oboe #'((cc . (oneRT1h two three four five sixRT1h)) (lh . ()) (rh . (ees)))
                    }""",
                ],
                site="before",
            )

            abjad.attach(trill_head_overrides, tup[0])

            abjad.attach(start_trill, tup[0])

            if len(tup) > 1:
                abjad.attach(stop_trill, tup[-1])

    return trills


def rewrite_empty_measures(score, voice_names=None):
    if voice_names is not None:
        voices = [score[_] for _ in voice_names]
    else:
        voices = abjad.iterate.components(score["Staff Group"], abjad.Staff)

    for voice in voices:
        shards = abjad.select.group_by_measure(abjad.select.leaves(voice))
        relevant_shards = []
        for shard in shards:
            if (
                all(isinstance(leaf, abjad.Rest) for leaf in shard)
                or all(isinstance(leaf, abjad.MultimeasureRest) for leaf in shard)
                or all(isinstance(leaf, abjad.Skip) for leaf in shard)
            ):
                relevant_shards.append(shard)

        rewrite_command = trinton.rewrite_meter_command(boundary_depth=-2)

        for shard in relevant_shards:
            rewrite_command(shard)


def moaning_graces(selector=trinton.pleaves(grace=False)):
    def graces(argument):
        selections = selector(argument)
        grace_groups = abjad.select.group_by_contiguity(selections)

        aftergrace_command = trinton.aftergrace_command(
            slash=True,
            selector=trinton.select_logical_ties_by_index(
                [-1], pitched=True, grace=False
            ),
        )

        for grace_group in grace_groups:
            aftergrace_command(grace_group)

    return graces


def contiguous_slurs(selector=trinton.pleaves()):
    def graces(argument):
        selections = selector(argument)
        grace_groups = abjad.select.group_by_contiguity(selections)

        for grace_group in grace_groups:
            abjad.slur(grace_group)

    return graces


def twist_bow_glissandi(partitions=[2], selector=trinton.logical_ties(pitched=True)):
    def glissandi(argument):
        selections = selector(argument)
        partitioned_selections = abjad.select.partition_by_counts(
            selections,
            partitions,
            cyclic=True,
            overhang=True,
        )

        glissando_command = trinton.continuous_glissando(
            zero_padding=True, selector=trinton.pleaves()
        )

        for partition in partitioned_selections:
            glissando_command(partition)

    return glissandi


def bracket_grace_command(selector=abjad.select.tuplets):
    def grace_command(argument):
        selections = selector(argument)
        tuplet_leaves = abjad.select.leaves(selections)

        for selection in selections:
            rmakers.duration_bracket(selection)

        abjad.attach(
            abjad.LilyPondLiteral(
                [
                    r"\set fontSize = #-3",
                    r"\my-hack-slash",
                    r"\override Staff.Beam.beam-thickness = #0.45",
                ],
                site="before",
            ),
            tuplet_leaves[0],
        )

        abjad.attach(
            abjad.LilyPondLiteral(
                [r"\set fontSize = #-1", r"\revert Staff.Beam.beam-thickness"],
                site="absolute_after",
            ),
            tuplet_leaves[-1],
        )

        abjad.attach(abjad.BeamCount(left=0, right=1), tuplet_leaves[0])

        abjad.attach(abjad.BeamCount(left=1, right=0), tuplet_leaves[-1])

        center_leaves_only = abjad.select.exclude(tuplet_leaves, [0, -1])

        for leaf in center_leaves_only:
            abjad.attach(abjad.BeamCount(left=1, right=1), leaf)

    return grace_command


def left_beam(selector=None):
    def beam(argument):
        if selector is not None:
            for tuplet in selector(argument):
                abjad.override(tuplet[0]).Beam.grow_direction = abjad.LEFT
        else:
            for tuplet in abjad.select.tuplets(argument):
                abjad.override(tuplet[0]).Beam.grow_direction = abjad.LEFT

    return beam


def right_beam(selector=None):
    def beam(argument):
        if selector is not None:
            for tuplet in selector(argument):
                abjad.override(tuplet[0]).Beam.grow_direction = abjad.RIGHT
        else:
            for tuplet in abjad.select.tuplets(argument):
                abjad.override(tuplet[0]).Beam.grow_direction = abjad.RIGHT

    return beam


def stop_on_string(selector, direction=abjad.UP):
    def attach_articulation(argument):
        selections = selector(argument)
        for selection in selections:
            aftergrace_container = abjad.AfterGraceContainer("c'16")
            literal = abjad.LilyPondLiteral(
                [
                    r"\once \override Stem.stencil = ##f",
                    r"\once \override Flag.stencil = ##f",
                    r"\once \override NoteHead.no-ledgers = ##t",
                    r"\once \override Accidental.stencil = ##f",
                    r"\once \override NoteHead.transparent = ##t",
                ],
                site="before",
            )
            abjad.attach(literal, abjad.select.leaf(aftergrace_container, 0))
            abjad.attach(
                abjad.Articulation("stop-on-string"),
                abjad.select.leaf(aftergrace_container, 0),
                direction=direction,
            )
            abjad.attach(aftergrace_container, selection)

    return attach_articulation


def multiple_muting(
    selector=abjad.select.chords, closed_fundamental=False, forgo_notehead_change=False
):
    def change_noteheads(argument):
        selections = selector(argument)

        for chord in abjad.select.chords(selections):
            for leaf in abjad.select.leaves(chord):
                leaf_duration = abjad.get.duration(leaf, preprolated=True)
                if leaf_duration > abjad.Duration((7, 16)):
                    head_shape = "harmonic-mixed"
                else:
                    head_shape = "harmonic"

                if closed_fundamental is False:
                    for head in leaf.note_heads:
                        if forgo_notehead_change is False:
                            abjad.tweak(head, rf"\tweak style #'{head_shape}")
                else:
                    noteheads = leaf.note_heads
                    notehead_pitches = [head.named_pitch.number for head in noteheads]
                    notehead_pitches.sort()
                    lowest_pitch = notehead_pitches[0]

                    for head in noteheads:
                        if head.named_pitch.number != lowest_pitch:
                            if forgo_notehead_change is False:
                                abjad.tweak(head, rf"\tweak style #'{head_shape}")

                noteheads = leaf.note_heads
                notehead_pitches = [head.named_pitch.number for head in noteheads]
                notehead_pitches.sort()
                highest_pitch = notehead_pitches[-1]

                for notehead in noteheads:
                    if notehead.named_pitch.number != highest_pitch:
                        abjad.tweak(notehead, r"\tweak Accidental.font-size #-2.5")
                        abjad.tweak(
                            notehead,
                            r"\tweak Accidental.color #(x11-color 'LightSlateBlue)",
                        )
                        # abjad.tweak(notehead, r"\tweak Accidental.parenthesized ##t")
                        abjad.tweak(
                            notehead, r"\tweak color #(x11-color 'LightSlateBlue)"
                        )
                        abjad.tweak(notehead, r"\tweak font-size #-2.5")

    return change_noteheads


def attach_oboe_double_harmonic_markups(
    selector, padding=11.25, right_padding=1.5, command=""
):
    def attach(argument):
        selections = selector(argument)
        grouped_selections = []

        pitch_group = []
        target_pitch_index = 0
        selection_counter = 1
        for selection in selections:
            selection_noteheads = selection.note_heads
            first_notehead = selection_noteheads[0]
            first_notehead_pitch = first_notehead.written_pitch
            target_pitches = [abjad.NamedPitch("eqs''"), abjad.NamedPitch("f''")]

            target_pitch = target_pitches[target_pitch_index]
            if first_notehead_pitch == target_pitch:
                # print(target_pitch)
                pitch_group.append(selection)

            else:
                # print("")
                new_group = [_ for _ in pitch_group]
                grouped_selections.append(new_group)
                pitch_group.clear()
                pitch_group.append(selection)
                target_pitch_index += 1
                target_pitch_index = target_pitch_index % 2
                target_pitch = target_pitches[target_pitch_index]

            if selection_counter >= len(selections):
                new_group = [_ for _ in pitch_group]
                grouped_selections.append(new_group)

            selection_counter += 1

        # for group in grouped_selections:
        #     print(group)
        #
        # breakpoint()

        for selection_group in grouped_selections:
            first_leaf = abjad.select.leaf(selection_group, 0, pitched=True)
            # print("first leaf:")
            # print(first_leaf)
            # print("")
            first_noteheads = first_leaf.note_heads
            first_notehead = first_noteheads[0]
            first_notehead_pitch = first_notehead.written_pitch
            # print("first notehead's pitch:")
            # print(first_notehead_pitch)
            # print("")
            # print("")

            if first_notehead_pitch == abjad.NamedPitch("eqs''"):
                markup_string = r"\markup \override #'(size . .6) { \woodwind-diagram #'oboe #'((cc . (oneRT1h two three four five sixRT1h)) (lh . ()) (rh . (ees))) }"

            if first_notehead_pitch == abjad.NamedPitch("f''"):
                markup_string = r"\markup \override #'(size . .6) { \woodwind-diagram #'oboe #'((cc . (oneRT1h two three four five)) (lh . ()) (rh . ())) }"

            if len(selection_group) > 1:
                spanner_command = trinton.hooked_spanner_command(
                    string=markup_string,
                    full_string=True,
                    padding=padding,
                    style="dashed-line-with-hook",
                    selector=trinton.select_leaves_by_index([0, -1], pitched=True),
                    right_padding=right_padding,
                    command=command,
                )

                spanner_command(selection_group)

            else:
                markup = abjad.Markup(markup_string)
                markup = abjad.bundle(
                    markup, abjad.Tweak(rf"- \tweak padding {padding - 8}")
                )
                abjad.attach(markup, first_leaf, direction=abjad.UP)

    return attach


def smorzando(selector, angles=1, padding=0, direction=abjad.UP):
    def smorz(argument):
        selections = selector(argument)
        markup_string = r"""\markup {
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
                }"""

        for _ in range(0, angles):

            markup_string += r"""
                    \hspace #-0.77
                    {
                        \char ##xe610
                    }
                    \hspace #-0.77
                    {
                        \char ##xe611
                    }"""

        markup_string += r"""
            }
        }"""

        markup = abjad.Markup(markup_string)
        markup = abjad.bundle(markup, abjad.Tweak(rf"- \tweak padding {padding}"))
        markup = abjad.bundle(markup, abjad.Tweak(rf"- \tweak X-extent ##f"))

        for selection in selections:
            abjad.attach(markup, selection, direction=direction)

    return smorz


def half_note_signifier(
    selector=trinton.pleaves(grace=False),
    direction=abjad.UP,
    padding=None,
):
    def attach_markups(argument):
        selections = selector(argument)

        for selection in selections:
            note_duration = abjad.get.duration(selection, preprolated=True)

            if note_duration > abjad.Duration(
                (15, 32)
            ) and note_duration < abjad.Duration(abjad.Duration((1, 1))):
                _numerator_to_dot_amount = {1: 0, 3: 1, 7: 2, 15: 3}

                dots = []

                numerator = note_duration.numerator

                dot_amount = _numerator_to_dot_amount[numerator]

                for _ in range(0, dot_amount):
                    dots.append(".")

                dots = "".join(dots)

                note_markup_string = (
                    rf"""\markup {{ \hspace #-2 {{ ( \note {{2}} #2 {dots} ) }} }}"""
                )

                note_markup = abjad.Markup(note_markup_string)

                if padding is not None:
                    note_markup = abjad.bundle(
                        note_markup, rf"- \tweak padding {padding}"
                    )

                abjad.attach(
                    note_markup, abjad.select.leaf(selection, 0), direction=direction
                )

    return attach_markups


def bow_contact_staff(selector, reset=None, reversion_line_count=5):
    def attach_literals(argument):
        selections = selector(argument)
        start_literal = abjad.LilyPondLiteral(
            [
                r"\override Accidental.stencil = ##f",
                r"\override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)",
                r"\override Staff.Clef.stencil = #ly:text-interface::print",
                r"\override Staff.Clef.text = \bow-clef",
                r"\override Glissando.bound-details.left.padding = #0.5",
                r"\override Glissando.bound-details.right.padding = #0.5",
                r"\override Staff.NoteHead.no-ledgers = ##t",
                r"\staff-line-count 3",
                r"\override Staff.StaffSymbol.line-positions = #'(9 0 -9)",
            ],
            site="before",
        )

        stop_literal = abjad.LilyPondLiteral(
            [
                r"\revert Accidental.stencil",
                r"\revert Staff.Clef.stencil",
                r"\revert Glissando.bound-details.left.padding",
                r"\revert Glissando.bound-details.right.padding",
                r"\revert Staff.NoteHead.no-ledgers",
                r"\revert Staff.StaffSymbol.line-positions",
            ],
            site="absolute_after",
        )

        line_count_reversion = abjad.LilyPondLiteral(
            [
                rf"\staff-line-count {reversion_line_count}",
            ],
            site="before",
        )

        barline_literal = abjad.LilyPondLiteral(
            [
                r"\revert Staff.BarLine.bar-extent",
            ],
            site="absolute_after",
        )

        if reset is None or reset is False:
            abjad.attach(abjad.Clef("treble"), selections[0])
            abjad.attach(start_literal, selections[0])

        if reset is None or reset is True:
            abjad.attach(stop_literal, selections[-2])
            abjad.attach(barline_literal, selections[-1])
            abjad.attach(line_count_reversion, selections[-1])

    return attach_literals


def transposition(instrument, selector=trinton.logical_ties(pitched=True)):
    def transpose(argument):
        selections = selector(argument)
        _instrument_to_transposition = {"baritone saxophone": 21, "bass clarinet": 14}

        interval_of_transposition = _instrument_to_transposition[instrument]

        for selection in selections:
            leaves = abjad.select.leaves(selection)
            for leaf in leaves:
                if isinstance(leaf, abjad.Chord):
                    note_heads = leaf.note_heads
                    for note_head in note_heads:
                        pitch = note_head.written_pitch.number
                        new_pitch = pitch + interval_of_transposition
                        note_head.written_pitch = new_pitch
                else:
                    pitch = leaf.written_pitch.number
                    new_pitch = pitch + interval_of_transposition
                    leaf.written_pitch = new_pitch

    return transpose


def guitar_note_heads(selector):
    def note_heads(argument):
        selections = selector(argument)
        for selection in selections:
            notes = abjad.select.leaves(selection)
            for note in notes:
                pitch = note.written_pitch.number
                if pitch == int(pitch):
                    pass
                else:
                    notehead_command = trinton.change_notehead_command(
                        notehead="half-harmonic", selector=trinton.pleaves()
                    )
                    notehead_command(note)

    return note_heads


def bass_clarinet_teeth_glissandi(
    selector=trinton.leaves(grace=False), index=0, peak_multipliers=[2]
):
    def glissandi(argument):
        selections = selector(argument)

        peak_amounts = [2, 4, 5, 3, 2, 1, 2, 4]
        peak_amounts = trinton.rotated_sequence(peak_amounts, index % len(peak_amounts))

        amplitude_sequence = peak_amounts[::-1]

        glissando_leaves = []

        amplitude_sequence_index = 0
        for leaf in abjad.select.leaves(selections, pitched=True, grace=False):
            if abjad.get.has_indicator(leaf, abjad.Glissando):
                glissando_leaves.append(leaf)

        for selection, peak_amount, peak_multiplier in zip(
            glissando_leaves,
            itertools.cycle(peak_amounts),
            itertools.cycle(peak_multipliers),
        ):
            peak_amount = peak_amount * peak_multiplier
            amplitudes = []
            rotated_amplitude_sequence = trinton.rotated_sequence(
                amplitude_sequence, amplitude_sequence_index % len(amplitude_sequence)
            )
            for _ in range(0, peak_amount):
                amplitudes.append(
                    rotated_amplitude_sequence[_ % len(rotated_amplitude_sequence)]
                )
            amplitude_sequence_index += peak_amount

            temp_amplitudes = []
            for amplitude in amplitudes:
                temp_amplitudes.append(amplitude)
                temp_amplitudes.append(amplitude * -1)

            amplitudes = temp_amplitudes

            lines = [
                r"\fancy-gliss",
                "   #'(",
            ]
            for i, amplitude in enumerate(amplitudes):
                s = f"      ({i} 0 {i}.5 {amplitude} {i + 1} 0)"
                lines.append(s)
            lines.append(f" )")
            lines.append(" #-2")

            fancy_gliss = "\n".join(lines)

            abjad.attach(abjad.LilyPondLiteral(fancy_gliss, site="before"), selection)

    return glissandi


def bass_clarinet_teeth_staff(
    selector=trinton.leaves(),
    reversion_line_count=5,
    reversion_clef="treble",
    reset=False,
):
    def teeth(argument):
        selections = selector(argument)

        start_literal = abjad.LilyPondLiteral(
            [
                r"\override Staff.BarLine.bar-extent = #'(-2 . 5.5)",
                r"\override Staff.Clef.stencil = #ly:text-interface::print",
                r"\override Staff.Clef.text = \teeth-clef",
                r"\override Glissando.bound-details.left.padding = #0.5",
                r"\override Glissando.bound-details.right.padding = #0.5",
                r"\staff-line-count 8",
                r"\override Staff.StaffSymbol.line-positions = #'(-4 -2 0 2 4 11 15.75 20.5)",
            ],
            site="before",
        )

        stop_literal = abjad.LilyPondLiteral(
            [
                r"\revert Staff.BarLine.bar-extent" r"\revert Staff.Clef.stencil",
                r"\revert Glissando.bound-details.left.padding",
                r"\revert Glissando.bound-details.right.padding",
                r"\revert Staff.StaffSymbol.line-positions",
            ],
            site="absolute_after",
        )

        line_count_reversion = abjad.LilyPondLiteral(
            [
                rf"\staff-line-count {reversion_line_count}",
            ],
            site="before",
        )

        barline_literal = abjad.LilyPondLiteral(
            [
                r"\revert Staff.BarLine.bar-extent",
            ],
            site="absolute_after",
        )

        if reset is None or reset is False:
            abjad.attach(abjad.Clef(reversion_clef), selections[0])
            abjad.attach(start_literal, selections[0])

        if reset is None or reset is True:
            abjad.attach(stop_literal, selections[-2])
            abjad.attach(barline_literal, selections[-1])
            abjad.attach(line_count_reversion, selections[-1])

    return teeth


def vibrato_spanner(
    selector=trinton.logical_ties(pitched=True, grace=False),
    index=0,
    peak_multiplier=2,
    hspace=-2.2,
):
    def vibrato(argument):
        selections = selector(argument)
        container = abjad.Container()
        components = rmakers.tuplet(
            [abjad.get.duration(tie) for tie in selections], [(1,)]
        )
        container.extend(components)

        for tie in abjad.select.logical_ties(container, pitched=True, grace=False):
            duration_line_command = trinton.duration_line(
                selector=trinton.logical_ties(pitched=True, grace=False),
                color=False,
                sustained=True,
                visible_grace=False,
                on_beat_graces=False,
                fraction=None,
            )

            duration_line_command(tie)

        lily_strings = [abjad.lilypond(component) for component in container]

        peak_amounts = [2, 4, 5, 3, 2, 1, 2, 4]
        peak_amounts = trinton.rotated_sequence(peak_amounts, index % len(peak_amounts))

        amplitude_sequence = peak_amounts[::-1]
        peak_amounts = [_ * peak_multiplier for _ in peak_amounts]

        amplitude_sequence_index = 0
        for selection, lily_string, peak_amount in zip(
            selections, lily_strings, itertools.cycle(peak_amounts)
        ):
            amplitudes = []
            rotated_amplitude_sequence = trinton.rotated_sequence(
                amplitude_sequence, amplitude_sequence_index % len(amplitude_sequence)
            )
            for _ in range(0, peak_amount):
                amplitudes.append(
                    rotated_amplitude_sequence[_ % len(rotated_amplitude_sequence)]
                )
            amplitude_sequence_index += peak_amount

            temp_amplitudes = []
            for amplitude in amplitudes:
                temp_amplitudes.append(amplitude)
                temp_amplitudes.append(amplitude * -1)

            amplitudes = temp_amplitudes

            lines = [
                r"\fancy-gliss",
                "   #'(",
            ]
            for i, amplitude in enumerate(amplitudes):
                s = f"      ({i} 0 {i}.5 {amplitude} {i + 1} 0)"
                lines.append(s)
            lines.append(f" )")
            lines.append(" #-2")

            fancy_gliss = "\n".join(lines)

            markup = abjad.Markup(
                rf"""\markup {{
                \hspace #{hspace}
                \score {{
                    \new Staff \with {{
                      \remove "Time_signature_engraver"
                    }}
                    {{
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
                        {fancy_gliss}
                        {lily_string}
                    }}
                    \layout {{
                      ragged-right = ##t
                      indent = 0\cm
                    }}
                  }}
                }}"""
            )

            abjad.attach(markup, abjad.select.leaf(selection, 0), direction=abjad.UP)

    return vibrato


def flute_flageolets(selector=trinton.pleaves(), ametric=True, ottava=True):
    def attach(argument):
        selections = selector(argument)
        selections = abjad.select.leaves(selections)

        selection_groups = abjad.select.group_by_contiguity(selections)

        for group in selection_groups:
            all_but_first = abjad.select.exclude(group, [0])

            handler = evans.PitchHandler(["g''''", "a''''", "b''''", "a''''"])

            abjad.attach(
                abjad.LilyPondLiteral(r"\set fontSize = #-3", "before"), group[0]
            )

            if ottava is True:
                abjad.attach(abjad.Ottava(n=1), group[0])

            abjad.slur(group)

            for tie in abjad.select.logical_ties(group):
                abjad.attach(abjad.Articulation("flageolet"), abjad.select.leaf(tie, 0))

            if ametric is True:
                for leaf in all_but_first:
                    abjad.attach(
                        abjad.LilyPondLiteral(
                            r"\once \override Stem.stencil = ##f", "before"
                        ),
                        leaf,
                    )
                    abjad.attach(
                        abjad.LilyPondLiteral(
                            r"\once \override Beam.stencil = ##f", "before"
                        ),
                        leaf,
                    )
                    abjad.attach(
                        abjad.LilyPondLiteral(
                            r"\once \override Flag.stencil = ##f", "before"
                        ),
                        leaf,
                    )

            abjad.attach(
                abjad.LilyPondLiteral(r"\set fontSize = #-1", "after"), group[-1]
            )

            if ottava is True:
                abjad.attach(abjad.Ottava(n=0, site="after"), group[-1])

            if ametric is True:
                abjad.beam(group[0:2])

            handler(group)

    return attach


# structure


def annotate_form(voice, material, stage, measure_range):
    _material_to_color = {
        1: "darkgreen",
        2: "cyan",
        3: "darkmagenta",
        4: "darkblue",
        5: "darkred",
    }

    trinton.make_music(
        lambda _: trinton.select_target(_, measure_range),
        evans.RhythmHandler(
            evans.talea([100000], 4),
        ),
        trinton.linear_attachment_command(
            attachments=[
                trinton.boxed_markup(
                    string=rf"""Material {material} | {stage}""",
                    tweaks=[
                        abjad.Tweak(
                            rf"""- \tweak color {_material_to_color[material]}"""
                        )
                    ],
                    column="\center-column",
                    font_name="Bodoni72 Book",
                    fontsize=4,
                    string_only=False,
                ),
                abjad.LilyPondLiteral(
                    rf"""\staffHighlight {_material_to_color[material]} """,
                    site="before",
                ),
                abjad.LilyPondLiteral(r"\stopStaffHighlight", site="absolute_after"),
            ],
            selector=trinton.select_leaves_by_index([0, 0, -1]),
            direction=abjad.UP,
        ),
        voice=voice,
    )
