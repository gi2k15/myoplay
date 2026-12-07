<!-- Single-line text that scrolls back and forth only when it would be truncated -->
<template>
  <span
    ref="root"
    class="marquee"
    :class="{ 'marquee--on': overflow > 0 }"
    :style="{ '--marquee-shift': `${-overflow}px`, '--marquee-time': `${duration}s` }"
  >
    <span ref="inner" class="marquee-inner">{{ text }}</span>
  </span>
</template>

<script lang="ts" setup>
import { computed, onBeforeUnmount, onMounted, ref, watch } from 'vue';

const props = defineProps<{ text?: string }>();

const root = ref<HTMLElement>();
const inner = ref<HTMLElement>();
const overflow = ref(0);

// ~30 px/s while moving (70% of the cycle); the rest is the pause at each end
const duration = computed(() => Math.max(3, overflow.value / 30 / 0.7));

const measure = () => {
  if (!root.value || !inner.value) return;
  overflow.value = Math.max(0, inner.value.offsetWidth - root.value.clientWidth);
};

let observer: ResizeObserver | undefined;

onMounted(() => {
  // Fires once on observe, and again when a hidden container (dialog, tab) gets a size
  observer = new ResizeObserver(measure);
  observer.observe(root.value!);
  document.fonts.ready.then(measure);
});
onBeforeUnmount(() => observer?.disconnect());

watch(() => props.text, measure, { flush: 'post' });
</script>

<style scoped>
.marquee {
  display: block;
  min-width: 0;
  max-width: 100%;
  overflow: hidden;
  white-space: nowrap;
  text-overflow: ellipsis;
}

/* With reduced motion the ellipsis stays */
@media (prefers-reduced-motion: no-preference) {
  .marquee--on .marquee-inner {
    display: inline-block;
    animation: marquee var(--marquee-time) linear infinite alternate;
  }
}

@keyframes marquee {
  0%,
  15% {
    transform: translateX(0);
  }

  85%,
  100% {
    transform: translateX(var(--marquee-shift));
  }
}
</style>
