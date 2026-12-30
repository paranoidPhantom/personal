<script lang="ts" setup>
import PortraitSvg from "~/assets/graphics/portrait.svg?raw";
import PatternSvg from "~/assets/graphics/pattern.svg?raw";

const { y } = useWindowScroll();

const clamp = (num: number, min: number, max: number) => {
    return Math.min(Math.max(num, min), max);
};

const animationSlowdown = 2;

const activateAnimations = ref(0);

onMounted(() => {
    setTimeout(() => {
        activateAnimations.value = 1;
    }, 200);
    setTimeout(() => {
        activateAnimations.value = 2;
    }, 600);
});
const client = ref(false);
const portraitDuration = ref(5);
onMounted(() => {
    client.value = true;
    setTimeout(() => portraitDuration.value = 1, portraitDuration.value * 1000 / 2)
});

const VACATION = false;
</script>

<template>
    <section class="h-screen overflow-hidden">
        <div
            class="pointer-events-none absolute w-full left-0 top-0 left-1/2 -translate-x-1/2 overflow-hidden border-b border-b-neutral-800 border-opacity-100"
            :style="{
                '--tw-border-opacity': clamp(y / 200, 0, 1),
            }"
        >
            <SvgAnimator
                :animate="
                    activateAnimations > 1
                        ? clamp(y, 0, 100 * animationSlowdown) /
                          animationSlowdown
                        : 100
                "
                :duration="portraitDuration"
                :svg="PortraitSvg"
                :path-length="450"
                style="aspect-ratio: 1.1526479751"
                class="absolute right-0 bottom-0 w-3/4 sm:w-1/2 lg:w-1/3"
            />
            <SvgAnimator
                classes="pattern"
                :animate="
                    activateAnimations > 0
                        ? clamp(y, 0, 100 * animationSlowdown) /
                          animationSlowdown
                        : 100
                "
                :duration="2"
                :svg="PatternSvg"
                :path-length="7000"
                width="max(100%, 1200px)"
                height="100vh"
            />
        </div>
        <div class="h-full flex items-center justify-center">
            <h1 class="sr-only">Andrei Hudalla</h1>
            <div v-show="client" class="space-y-2">
                <p data-aos="fade-left" class="text-xl">
                    {{ $t("hero.intro") }}
                </p>
                <p data-aos="fade-left" data-aos-delay="50">
                    {{ $t("hero.status") }}
                    <NuxtLink v-if="VACATION" :to="$t('hero.vacationTag.href')">
                        <Tag
                            >{{ $t("hero.vacationTag") }}
                            <Icon name="fluent-emoji-flat:palm-tree" />
                        </Tag>
                    </NuxtLink>
                    <NuxtLink v-else :to="$t('hero.statusTag.href')">
                        <Tag
                            class="border border-[#2958F0] transition-colors duration-300 delay-300"
                            :style="{
                                '--tw-border-opacity': activateAnimations
                                    ? '1'
                                    : '0',
                            }"
                            >{{ $t("hero.statusTag") }}</Tag
                        >
                    </NuxtLink>
                </p>
                <p data-aos="fade-left" data-aos-delay="100">
                    {{ $t("hero.education") }}
                    <NuxtLink :to="$t('hero.universityTag.href')">
                        <Tag>{{ $t("hero.universityTag") }}</Tag>
                    </NuxtLink>
                    {{ $t("hero.forLabel") }}
                    <NuxtLink :to="$t('hero.degreeProgramTag.href')">
                        <Tag>{{ $t("hero.degreeProgramTag") }}</Tag></NuxtLink
                    >
                </p>
            </div>
        </div>
    </section>
</template>

<style lang="scss" scoped>
.pattern {
    mask-image:
        linear-gradient(to top, rgba(0, 0, 0, 1), rgba(0, 0, 0, 0)),
        linear-gradient(to bottom, rgba(0, 0, 0, 1), rgba(0, 0, 0, 0));
    mask-size: 100% 50%;
    mask-repeat: no-repeat;
    mask-position:
        left top,
        left bottom;
}
</style>
