import abjad
from abjadext import rmakers
import baca
import evans
import trinton
import itertools
import random
from eschaton import library
from eschaton import meter


def rhythm_1(
    stage, selector=trinton.logical_ties(pitched=True, grace=False), invert_rest=False
):
    def make_rhythm_1(argument):
        subdivisions = selector(argument)
        tuplet_durations = [
            abjad.get.duration(_, preprolated=True) for _ in subdivisions
        ]
        if stage == 1:
            if invert_rest is True:
                tuplet_ratio = (1, -1)
            else:
                tuplet_ratio = (-1, 1)

        if stage == 2:
            if invert_rest is True:
                tuplet_ratio = (2, -1)
            else:
                tuplet_ratio = (-1, 2)

        if stage == 3:
            if invert_rest is True:
                tuplet_ratio = (3, -1)
            else:
                tuplet_ratio = (-1, 3)

        container = abjad.Container()
        tuplets = rmakers.tuplet(tuplet_durations, [tuplet_ratio])
        container.extend(tuplets)

        rmakers.rewrite_dots(abjad.select.tuplets(container))
        rmakers.rewrite_sustained(abjad.select.tuplets(container))
        trinton.respell_tuplets(abjad.select.tuplets(container), rewrite_brackets=False)
        rmakers.trivialize(abjad.select.tuplets(container))
        rmakers.extract_trivial(abjad.select.tuplets(container))
        rhythm_selections = abjad.mutate.eject_contents(container)
        abjad.mutate.replace(argument, rhythm_selections)

    return make_rhythm_1


def rhythm_3(
    instrument,
    fuse_partitions=[2, 3, 3, 2],
    selector=trinton.logical_ties(pitched=True, grace=False),
):
    def make_rhythm_3(argument):
        subdivisions = selector(argument)
        if instrument == "piano":
            talea_counts = []

            for subdivision in subdivisions:
                subdivision_duration = abjad.get.duration(subdivision, preprolated=True)
                numerator = subdivision_duration.numerator
                denominator = subdivision_duration.denominator

                if denominator != 16:
                    modulator = 16 / denominator
                    modulated_numerator = numerator * modulator
                    modulated_numerator = int(modulated_numerator)
                    talea_counts.append(1)
                    rest_count = modulated_numerator - 1
                    rest_count = rest_count * -1
                    talea_counts.append(rest_count)

                else:
                    if numerator == 1:
                        talea_counts.append(1)
                    else:
                        talea_counts.append(1)
                        rest_count = numerator - 1
                        rest_count = rest_count * -1
                        talea_counts.append(rest_count)

            container = abjad.Container()
            talea = rmakers.talea(
                [abjad.get.duration(argument, preprolated=True)], talea_counts, 16
            )
            container.extend(talea)
            rmakers.rewrite_dots(abjad.select.tuplets(container))
            rmakers.rewrite_sustained(abjad.select.tuplets(container))
            trinton.respell_tuplets(
                abjad.select.tuplets(container), rewrite_brackets=False
            )
            rmakers.trivialize(abjad.select.tuplets(container))
            rmakers.extract_trivial(abjad.select.tuplets(container))
            rhythm_selections = abjad.mutate.eject_contents(container)
            abjad.mutate.replace(argument, rhythm_selections)

        if instrument == "strings":
            partitioned_subdivisions = abjad.select.partition_by_counts(
                subdivisions,
                fuse_partitions,
                cyclic=True,
                overhang=True,
            )

            for partition in partitioned_subdivisions:
                abjad.mutate.fuse(partition)

    return make_rhythm_3


def rhythm_4(stage, index, selector=trinton.logical_ties(pitched=True, grace=False)):
    def make_rhythm_4(argument):
        subdivisions = selector(argument)
        partitioned_subdivisions = abjad.select.partition_by_counts(
            subdivisions,
            [2, 1],
            cyclic=True,
            overhang=True,
        )

        container = abjad.Container()

        if stage == 1:
            tuplet_durations = [
                abjad.get.duration(partition) for partition in partitioned_subdivisions
            ]
            tuplets = rmakers.tuplet(tuplet_durations, [(1,)])
            container.extend(tuplets)

        if stage == 2:
            base_tuplets = [
                [4, 1, 1],
                [1, 1, 1, 2, 2],
                [6, 2, 1, 1],
                [1, 2, 2, 5],
                [3, 2, 1, 1],
                [1, 1, 1, 3],
            ]

            tuplet_ratios = [_ for _ in base_tuplets]

            for tuplet in base_tuplets:
                tuplet_permutations = list(itertools.permutations(tuplet))
                trimmed_tuplets = []
                [
                    trimmed_tuplets.append(_)
                    for _ in tuplet_permutations
                    if _ not in trimmed_tuplets
                ]

                for _ in trimmed_tuplets:
                    tuplet_ratios.append(_)

            tuplet_ratios = [tuple(_) for _ in tuplet_ratios]
            tuplet_ratios = trinton.rotated_sequence(
                tuplet_ratios, index % len(tuplet_ratios)
            )

            tuplet_durations = [
                abjad.get.duration(partition) for partition in partitioned_subdivisions
            ]

            tuplets = rmakers.tuplet(tuplet_durations, tuplet_ratios)

            container.extend(tuplets)

        if stage == 3:
            run_counts = [3, 5, 7]
            run_permutations = list(itertools.permutations(run_counts))
            trimmed_counts = []
            [
                trimmed_counts.append(_)
                for _ in run_permutations
                if _ not in trimmed_counts
            ]

            trimmed_counts = abjad.sequence.flatten(trimmed_counts)

            tuplet_ratios = []

            for count in trimmed_counts:
                tuplet = [1 for _ in range(0, count)]
                tuplet = tuple(tuplet)
                tuplet_ratios.append(tuplet)

            tuplet_ratios = trinton.rotated_sequence(
                tuplet_ratios, index % len(tuplet_ratios)
            )
            tuplet_durations = [
                abjad.get.duration(partition) for partition in partitioned_subdivisions
            ]
            tuplets = rmakers.tuplet(tuplet_durations, tuplet_ratios)

            container.extend(tuplets)

        rmakers.rewrite_dots(abjad.select.tuplets(container))
        rmakers.rewrite_sustained(abjad.select.tuplets(container))
        trinton.respell_tuplets(abjad.select.tuplets(container), rewrite_brackets=False)
        rmakers.trivialize(abjad.select.tuplets(container))
        rmakers.extract_trivial(abjad.select.tuplets(container))
        rhythm_selections = abjad.mutate.eject_contents(container)
        abjad.mutate.replace(argument, rhythm_selections)

    return make_rhythm_4


def rhythm_5(
    stage,
    voice,
    partitions=[3, 4],
    selector=trinton.logical_ties(pitched=True, grace=False),
):
    def make_rhythm_5(argument):
        subdivisions = selector(argument)

        tuplet_durations = [
            abjad.get.duration(_, preprolated=True) for _ in subdivisions
        ]

        partitioned_subdivisions = abjad.select.partition_by_counts(
            subdivisions,
            partitions,
            cyclic=True,
            overhang=True,
        )

        tuplet_ratios = []

        for partition in partitioned_subdivisions:
            tuplet_ratio = []
            for tie in abjad.select.logical_ties(partition):
                tie_duration = abjad.get.duration(tie, preprolated=True)
                numerator = tie_duration.numerator
                denominator = tie_duration.denominator

                if denominator != 16:
                    modulator = 16 / denominator
                    modulated_numerator = numerator * modulator
                    modulated_numerator = int(modulated_numerator)
                    tuplet_ratio.append(modulated_numerator)

                else:
                    tuplet_ratio.append(numerator)

            retrograde_tuplet = tuplet_ratio[::-1]
            inverted_tuplet = trinton.rotated_sequence(tuplet_ratio, 1)

            tuplet_ratio = tuple(tuplet_ratio)
            retrograde_tuplet_ratio = tuple(retrograde_tuplet)
            inverted_tuplet_ratio = tuple(inverted_tuplet)

            if stage == 1:
                tuplet_ratios.append(tuplet_ratio)
                tuplet_ratios.append(retrograde_tuplet_ratio)
            if stage == 2 or stage == 3:
                if voice == 1:
                    tuplet_ratios.append(tuplet_ratio)
                    tuplet_ratios.append(inverted_tuplet_ratio)
                    tuplet_ratios.append(retrograde_tuplet_ratio)
                if voice == 2:
                    tuplet_ratios.append(inverted_tuplet_ratio)
                    tuplet_ratios.append(retrograde_tuplet_ratio)
                    tuplet_ratios.append(tuplet_ratio)
                if voice == 3:
                    tuplet_ratios.append(retrograde_tuplet_ratio)
                    tuplet_ratios.append(tuplet_ratio)
                    tuplet_ratios.append(inverted_tuplet_ratio)

        container = abjad.Container()
        tuplets = rmakers.tuplet(tuplet_durations, tuplet_ratios)
        container.extend(tuplets)

        if stage == 3:
            tie_selector = trinton.patterned_tie_index_selector(
                indices=[2], period=7, pitched=True, grace=False
            )

            relevant_ties = tie_selector(container)

            for tie in relevant_ties:
                tie_duration = abjad.get.duration(tie, preprolated=True)
                if tie_duration >= abjad.Duration((1, 16)):
                    tuplet = rmakers.tuplet(
                        [abjad.get.duration(tie, preprolated=True)], [(1, 1, 1)]
                    )
                    rmakers.rewrite_dots(tuplet)
                    trinton.respell_tuplets(tuplet, rewrite_brackets=False)
                    abjad.mutate.replace(tie, tuplet)

        if stage == 1:
            rest_indices = [0, 3, 4]

        if stage == 2:
            rest_indices = [0, 2]

        if stage == 3:
            rest_indices = [2]

        patterned_tie_index_selector = trinton.patterned_tie_index_selector(
            indices=rest_indices,
            period=7,
            first=False,
            last=False,
            pitched=True,
            grace=False,
            exclude=None,
        )

        rest_notes = patterned_tie_index_selector(container)
        rmakers.force_rest(rest_notes)

        rmakers.rewrite_dots(abjad.select.tuplets(container))
        rmakers.rewrite_sustained(abjad.select.tuplets(container))
        rmakers.rewrite_rest_filled(abjad.select.tuplets(container))
        for tuplet in abjad.select.tuplets(container):
            prolation = tuplet.implied_prolation
            numerator = prolation.denominator
            denominator = prolation.numerator
            if (
                isinstance(abjad.get.parentage(tuplet).parent, abjad.Tuplet)
                and numerator == 3
                and denominator == 2
            ):
                pass
            else:
                trinton.respell_tuplets([tuplet], rewrite_brackets=False)
        rmakers.trivialize(abjad.select.tuplets(container))
        rmakers.extract_trivial(abjad.select.tuplets(container))

        rhythm_selections = abjad.mutate.eject_contents(container)
        abjad.mutate.replace(argument, rhythm_selections)

    return make_rhythm_5


def bass_clarinet_staff_fingerings(
    selector=abjad.select.components,
    voice_label=1,
):
    def fingering(argument):
        original_voice = abjad.Voice(name=f"teeth voice {voice_label}")
        abjad.mutate.wrap(abjad.mutate.copy(argument), original_voice)

        copied_selections = abjad.mutate.copy(argument)

        fingering_voice = abjad.Voice(name=f"fingering voice {voice_label}")
        abjad.mutate.wrap(copied_selections, fingering_voice)

        for logical_tie in abjad.select.logical_ties(fingering_voice, pitched=True):
            first_leaf = abjad.select.leaf(logical_tie, 0)
            abjad.attach(
                abjad.LilyPondLiteral(
                    [
                        r"\once \override Voice.NoteHead.transparent = ##f",
                        r"\once \override NoteHead.duration-log = 2",
                    ],
                    site="before",
                ),
                first_leaf,
            )

        abjad.attach(
            abjad.LilyPondLiteral(
                [
                    r"\voiceOne",
                    r"\override Voice.Accidental.color = #(x11-color 'LightSlateBlue)",
                    r"\override Voice.Beam.stencil = ##f",
                    r"\override Voice.Dots.color = #(x11-color 'LightSlateBlue)",
                    r"\override Voice.Flag.stencil = ##f",
                    r"\override Voice.Glissando.color = #(x11-color 'LightSlateBlue)",
                    # r"\override Voice.NoteHead.transparent = ##t",
                    r"\override Voice.NoteHead.color = #(x11-color 'LightSlateBlue)",
                    r"\override Voice.NoteHead.layer = 1000",
                    r"\override Voice.Rest.transparent = ##t",
                    r"\override Voice.Stem.stencil = ##f",
                    r"\override Voice.Tie.stencil = ##f",
                    r"\override Voice.TupletNumber.stencil = ##f",
                    r"\override Voice.TupletBracket.stencil = ##f",
                ],
                site="before",
            ),
            abjad.select.leaf(fingering_voice, 0),
        )
        abjad.attach(
            abjad.LilyPondLiteral(
                [
                    r"\voiceTwo",
                    # r"\override Voice.TupletBracket.direction = #UP",
                    r"\override Voice.TupletBracket.outside-staff-priority = #500",
                ],
                site="before",
            ),
            abjad.select.leaf(original_voice, 0),
        )

        voice_container = abjad.Container(simultaneous=True)
        abjad.mutate.wrap(original_voice, voice_container)
        voice_container.append(fingering_voice)
        abjad.attach(abjad.LilyPondLiteral(r"\oneVoice", site="after"), voice_container)

        abjad.mutate.replace(argument, voice_container)

    return fingering


def harmonic_glissando_ricochet(
    selector=abjad.select.components,
    ricochet_selector=trinton.logical_ties(pitched=True, grace=False),
    voice_label=1,
):
    def ricochet(argument):
        original_voice = abjad.Voice(name=f"ricochet {voice_label} lower voice")
        abjad.mutate.wrap(abjad.mutate.copy(argument), original_voice)

        copied_selections = abjad.mutate.copy(argument)

        ricochet_voice = abjad.Voice(name=f"ricochet {voice_label} upper voice")
        abjad.mutate.wrap(copied_selections, ricochet_voice)

        ricochets = ricochet_selector(ricochet_voice)

        for ricochet in ricochets:
            ricochet_duration = abjad.get.duration(ricochet, preprolated=True)

            container = abjad.Container()

            if ricochet_duration > abjad.Duration((1, 16)):
                accelerando_duration = abjad.Duration((1, 16))
                starting_denominator = accelerando_duration.denominator * 2
                ending_denominator = starting_denominator * 5
                ending_denominator = ending_denominator / 2

                accelerando = rmakers.accelerando(
                    [accelerando_duration],
                    [(1, starting_denominator), (1, ending_denominator), (1, 64)],
                )
                container.extend(accelerando)
                for leaf in abjad.select.leaves(container):
                    abjad.attach(abjad.Articulation("staccato"), leaf)

                # leftover_duration = ricochet_duration - abjad.Duration((1, 16))
                # leftover_rest = rmakers.tuplet([leftover_duration], [(-1,)])
                # container.extend(leftover_rest)
                leftover_duration = ricochet_duration - abjad.Duration((1, 16))
                leftover_skip = abjad.Skip(
                    (1, 1), multiplier=abjad.Multiplier(leftover_duration)
                )
                container.append(leftover_skip)

            else:
                accelerando_duration = ricochet_duration
                duration_denominator = accelerando_duration.denominator
                smaller_comparator = abjad.Duration((1, duration_denominator))
                larger_comparator = abjad.Duration((1, duration_denominator / 2))

                first_remainder = larger_comparator - accelerando_duration
                second_remainder = accelerando_duration - smaller_comparator

                if first_remainder >= second_remainder:
                    multiplier = 2
                    divisor = 2
                else:
                    multiplier = 1
                    divisor = 4

                starting_denominator = duration_denominator * multiplier
                ending_denominator = starting_denominator * 5
                ending_denominator = ending_denominator / divisor
                accelerando = rmakers.accelerando(
                    [accelerando_duration],
                    [(1, starting_denominator), (1, ending_denominator), (1, 64)],
                )
                container.extend(accelerando)
                for leaf in abjad.select.leaves(container):
                    abjad.attach(abjad.Articulation("staccato"), leaf)

            first_leaf = abjad.select.leaf(ricochet, 0)
            if isinstance(first_leaf, abjad.Chord):
                first_notehead = first_leaf.note_heads[-1]
                ricochet_pitch = first_notehead.written_pitch.name
            else:
                ricochet_pitch = first_leaf.written_pitch.name

            pitch_handler = evans.PitchHandler(pitch_list=[ricochet_pitch])
            pitch_handler(container)

            abjad.beam(abjad.select.leaves(container, pitched=True))
            abjad.override(
                abjad.select.leaf(container, 0)
            ).Beam.grow_direction = abjad.RIGHT
            abjad.attach(
                abjad.LilyPondLiteral(
                    [
                        r"\my-hack-slash",
                        r"\once \override NoteHead.X-extent = #'(0 . 0)",
                    ],
                    site="before",
                ),
                abjad.select.leaf(container, 0),
            )
            abjad.attach(
                abjad.Markup(r"\markup { \fontsize #-1 { balz. } }"),
                abjad.select.leaf(container, 0),
                direction=abjad.UP,
            )
            rhythm_selections = abjad.mutate.eject_contents(container)

            abjad.mutate.replace(ricochet, rhythm_selections)

        for leaf in abjad.select.leaves(ricochet_voice, pitched=True, grace=False):
            if abjad.get.has_indicator(leaf, abjad.Articulation):
                abjad.detach(abjad.Articulation, leaf)
            else:
                leaf_duration = abjad.get.duration(leaf, preprolated=True)
                replacement_skip = abjad.Skip(
                    (1, 1), multiplier=abjad.Multiplier(leaf_duration)
                )
                abjad.mutate.replace(leaf, replacement_skip)

        abjad.attach(
            abjad.LilyPondLiteral(
                [
                    r"\voiceOne",
                    r"\override Voice.TupletNumber.stencil = ##f",
                    r"\override Voice.TupletBracket.stencil = ##f",
                    r"\override Voice.Rest.transparent = ##t",
                    r"\override Voice.Accidental.stencil = ##f",
                    r"\override Voice.NoteHead.transparent = ##t",
                    r"\override Voice.NoteHead.no-ledgers = ##t",
                    # r"\override Voice.NoteHead.X-extent = #'(0 . 0)",
                    r"\override Voice.Dots.stencil = ##f",
                    r"\override Voice.Flag.stencil = ##f",
                ],
                site="before",
            ),
            abjad.select.leaf(ricochet_voice, 0),
        )
        abjad.attach(
            abjad.LilyPondLiteral(
                [
                    r"\voiceTwo",
                    r"\override Voice.TupletBracket.direction = #UP",
                    r"\override Voice.TupletBracket.outside-staff-priority = #500",
                ],
                site="before",
            ),
            abjad.select.leaf(original_voice, 0),
        )

        voice_container = abjad.Container(simultaneous=True)
        abjad.mutate.wrap(original_voice, voice_container)
        voice_container.append(ricochet_voice)
        abjad.attach(abjad.LilyPondLiteral(r"\oneVoice", site="after"), voice_container)

        abjad.mutate.replace(argument, voice_container)

    return ricochet


def return_section_1_bow_speed_talea(index):
    talea = []

    for _ in itertools.cycle([3, 3, 3, 2, 3, 3, 2, 2, 3, 3, 2, 2, 2, 3]):
        if sum(talea) < 105:
            talea.append(_)
        else:
            break

    for _ in itertools.cycle([6, 6, 6, 4, 6, 6, 4, 4, 6, 6, 4, 4, 4, 6]):
        if sum(talea) < 210:
            talea.append(_)
        else:
            break

    for _ in itertools.cycle([12, 12, 12, 8, 12, 12, 8, 8, 12, 12, 8, 8, 8, 12]):
        if sum(talea) < 315:
            talea.append(_)
        else:
            break

    for _ in itertools.cycle([12, 12, 12, 16, 12, 12, 16, 16, 12, 12, 16, 16, 16, 12]):
        if sum(talea) < 420:
            talea.append(_)
        else:
            break

    for _ in itertools.cycle([24, 24, 24, 32, 24, 24, 32, 32, 24, 24, 32, 32, 32, 24]):
        if sum(talea) < 525:
            talea.append(_)
        else:
            break

    talea_counts = trinton.rotated_sequence(talea, index % len(talea))

    rhythm_maker = evans.talea(talea_counts, 32)

    return rhythm_maker


def return_section_1_figures(accent=None, index=0, stage=1):
    initial_figure = [3, 1, 1, 2, 1]

    figure_permutations = list(itertools.permutations(initial_figure))
    trimmed_permutations = []
    [
        trimmed_permutations.append(_)
        for _ in figure_permutations
        if _ not in trimmed_permutations
    ]

    figure_permutations = trinton.rotated_sequence(
        trimmed_permutations, index % len(trimmed_permutations)
    )

    if stage == 1:
        figure_permutations = figure_permutations

    if stage == 2:
        new_permutations = []

        expansion_counter = 1
        for figure in figure_permutations:
            new_figure = []

            for _ in figure:
                if _ == 3 or _ == 2:
                    new_beat = _ + expansion_counter
                    new_figure.append(new_beat)
                else:
                    new_figure.append(_)

            new_permutations.append(new_figure)
            expansion_counter += 1

        figure_permutations = new_permutations

    if stage == 3:
        figure_permutations = [[4, 1, -1]]

    final_tuplet_list = []

    for _ in figure_permutations:
        tuplet = tuple(_)
        final_tuplet_list.append(_)

    if accent is None:
        return final_tuplet_list

    else:
        final_final_tuplet_list = []

        for tuplet in figure_permutations:
            new_tuplet = []
            for _ in tuplet:
                if accent == "long":
                    if _ == 1:
                        new_tuplet.append(-1)
                    else:
                        new_tuplet.append(_)
                if accent == "short":
                    if _ != 1:
                        if _ > 0:
                            new_integer = _ * -1
                        else:
                            new_integer = _
                        new_tuplet.append(new_integer)
                    else:
                        new_tuplet.append(_)

            new_tuplet = tuple(new_tuplet)
            final_final_tuplet_list.append(new_tuplet)

        return final_final_tuplet_list


def turn_to_runs(selector=trinton.logical_ties(pitched=True, grace=False)):
    def runs(argument):
        selections = selector(argument)
        ties = abjad.select.logical_ties(selections)

        for tie in ties:
            tie_duration = abjad.get.duration(
                abjad.select.leaves(tie), preprolated=True
            )
            tie_numerator = tie_duration.numerator

            if tie_numerator < 3:
                attack_amount = tie_numerator * 4
            else:
                attack_amount = tie_numerator * 2

            tuplet_ratio = [1 for _ in range(0, attack_amount)]
            tuplet_ratio = tuple(tuplet_ratio)

            tuplets = rmakers.tuplet([tie_duration], [tuplet_ratio])

            container = abjad.Container()
            container.extend(tuplets)

            rmakers.rewrite_dots(abjad.select.tuplets(container))
            rmakers.rewrite_sustained(abjad.select.tuplets(container))
            rmakers.rewrite_rest_filled(abjad.select.tuplets(container))
            for tuplet in abjad.select.tuplets(container):
                prolation = tuplet.implied_prolation
                numerator = prolation.denominator
                denominator = prolation.numerator
                if (
                    isinstance(abjad.get.parentage(tuplet).parent, abjad.Tuplet)
                    and numerator == 3
                    and denominator == 2
                ):
                    pass
                else:
                    trinton.respell_tuplets([tuplet], rewrite_brackets=False)
            rmakers.trivialize(abjad.select.tuplets(container))
            rmakers.extract_trivial(abjad.select.tuplets(container))

            rhythm_selections = abjad.mutate.eject_contents(container)
            abjad.mutate.replace(tie, rhythm_selections)

    return runs
