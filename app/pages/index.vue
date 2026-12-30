<script lang="ts" setup>
useHead({
    titleTemplate: "%siteName",
});
</script>

<template>
    <div class="mx-auto flex max-w-[1000px] w-full flex-col px-8 sm:px-16">
        <HeroSection />
        <Technologies />
        <BookSection />
        <Articles />
        <div class="flex flex-col sm:flex-row justify-center gap-4 items-center mb-16">
            <a
                class="flex items-center gap-2"
                :href="$t('download_resume_url')"
                download="hudalla-dev-resume.pdf"
            >
                <Icon name="mdi:document" />
                {{ $t("download_resume") }}
            </a>
            <div class="hidden sm:block border-r border-r-neutral-700 shrink-0 h-8" />
            <div class="flex gap-2 items-center">
                <a
                    href="https://github.com/paranoidPhantom"
                    target="_blank"
                    class="leading-4"
                >
                    <Icon class="size-5" name="mdi:github" />
                </a>
                <a
                    href="https://t.me/paranoidPhantom"
                    target="_blank"
                    class="leading-4"
                >
                    <Icon class="size-5" name="mdi:telegram" />
                </a>
            </div>
            <div class="hidden sm:block border-r border-r-neutral-700 shrink-0 h-8" />
            <p class="leading-4 shrink-0 flex items-center gap-2">
                {{ $t("0rwx") }}
                <a target="_blank" href="https://0rwx.com">
                    <img src="https://img.shields.io/badge/AI-ZERO-grey?style=flat&logoSize=auto&labelColor=13171f" alt="AI:0">
                </a>
            </p>
        </div>
    </div>
</template>
