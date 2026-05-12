---
name: Academic Pulse
colors:
  surface: '#f8f9fa'
  surface-dim: '#d9dadb'
  surface-bright: '#f8f9fa'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f3f4f5'
  surface-container: '#edeeef'
  surface-container-high: '#e7e8e9'
  surface-container-highest: '#e1e3e4'
  on-surface: '#191c1d'
  on-surface-variant: '#494454'
  inverse-surface: '#2e3132'
  inverse-on-surface: '#f0f1f2'
  outline: '#7a7486'
  outline-variant: '#cbc3d7'
  surface-tint: '#6b3dd4'
  primary: '#2f007a'
  on-primary: '#ffffff'
  primary-container: '#4800b2'
  on-primary-container: '#b297ff'
  inverse-primary: '#cfbdff'
  secondary: '#006a6a'
  on-secondary: '#ffffff'
  secondary-container: '#90efef'
  on-secondary-container: '#006e6e'
  tertiary: '#342400'
  on-tertiary: '#ffffff'
  tertiary-container: '#4f3900'
  on-tertiary-container: '#d49f00'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#e9ddff'
  primary-fixed-dim: '#cfbdff'
  on-primary-fixed: '#22005d'
  on-primary-fixed-variant: '#521bbc'
  secondary-fixed: '#93f2f2'
  secondary-fixed-dim: '#76d6d5'
  on-secondary-fixed: '#002020'
  on-secondary-fixed-variant: '#004f4f'
  tertiary-fixed: '#ffdfa0'
  tertiary-fixed-dim: '#fbbc00'
  on-tertiary-fixed: '#261a00'
  on-tertiary-fixed-variant: '#5c4300'
  background: '#f8f9fa'
  on-background: '#191c1d'
  surface-variant: '#e1e3e4'
typography:
  headline-xl:
    fontFamily: Poppins
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Poppins
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Poppins
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Poppins
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Poppins
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-lg:
    fontFamily: Poppins
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.05em
  label-sm:
    fontFamily: Poppins
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 4px
  margin-page: 16px
  gutter-grid: 12px
  padding-card: 16px
  stack-sm: 8px
  stack-md: 16px
  stack-lg: 24px
---

## Brand & Style

The design system is engineered for the modern student—balancing the energy of social media with the structured discipline required for academic success. The brand personality is **scholarly yet kinetic**, evoking a sense of organized ambition. 

The style is **Corporate / Modern**, leaning heavily into a refined mobile-first experience. It prioritizes clarity and high-density information without sacrificing aesthetic appeal. By utilizing high-contrast primary accents against expansive white space and soft gray surfaces, the system ensures that data remains the hero. The interface should feel like a high-performance tool: reliable, fast, and intuitive, reducing the cognitive load of navigating complex student schedules and academic requirements.

## Colors

The color palette centers on **Deep Purple (#4800b2)** as the authoritative brand anchor. To facilitate a "multi-niche" organizational structure, the system employs functional color coding:

*   **Primary Purple:** Used for core navigation, high-level academic status, and primary actions.
*   **Teal (#008080):** Represents secondary academic categories like extracurriculars, labs, or collaboration features.
*   **Amber (#ffbf00):** Reserved for notifications, deadlines, and items requiring immediate student attention.
*   **Soft Gray (#f8f9fa):** Applied to background containers and surfaces to distinguish content modules from the true white background.

Maintain a high contrast ratio for all text elements to ensure accessibility on mobile screens under varying lighting conditions.

## Typography

The design system exclusively uses **Poppins** to convey a clean, geometric, and professional tone. 

*   **Hierarchy:** Use `Headline-XL` and `LG` for screen titles and major module headers. `Headline-MD` is optimized for card titles within the student portal.
*   **Readability:** `Body-LG` is the standard for long-form content, while `Body-MD` serves as the workhorse for metadata and descriptive text.
*   **Functionality:** `Label-LG` should be used for section headers in settings or small caps indicators for multi-niche categories. 

Tighten letter-spacing slightly on larger headlines to maintain a cohesive, "app-like" density.

## Layout & Spacing

The layout follows a **fluid 4-column grid** optimized for mobile viewports (typically 360dp - 411dp). 

*   **Margins:** A standard 16px lateral margin ensures content does not bleed into device edges.
*   **Rhythm:** An 8pt spatial system is used for vertical stacking (`stack-sm`, `stack-md`, `stack-lg`). 
*   **Density:** Content density should be high but organized. Use `Soft Gray` surfaces to group related data points (like a class schedule or a list of grades) into distinct "containers" that span the full width of the grid minus the margins.

## Elevation & Depth

This design system utilizes **Tonal Layers** rather than heavy shadows to indicate hierarchy, keeping the interface clean and "data-driven."

1.  **Level 0 (Background):** Pure White (#ffffff).
2.  **Level 1 (Surface):** Soft Gray (#f8f9fa) containers used for the main content areas.
3.  **Level 2 (Active/Interactive):** Subtle, ultra-diffused shadows (4px blur, 2% opacity) are only permitted on primary action cards or floating buttons to suggest interactivity.
4.  **Low-Contrast Outlines:** Use 1px borders in a slightly darker gray (#e9ecef) for input fields and non-elevated cards to define boundaries without adding visual weight.

## Shapes

The design system adopts a **Rounded** corner strategy (Level 2) to soften the professional aesthetic and make it feel more approachable to students.

*   **Buttons & Inputs:** 0.5rem (8px) corner radius.
*   **Cards & Modals:** 1rem (16px) corner radius for prominent containers.
*   **Chips & Tags:** Fully pill-shaped (2rem+) to distinguish them as interactive, categorical elements.

Consistency in corner radii is critical to maintaining the "System" feel across diverse modules like Grade Trackers and Course Enrollment.

## Components

*   **Buttons:** Primary buttons use the Deep Purple background with White text. Secondary buttons use a Teal or Amber outline. All buttons should have a minimum height of 48dp for touch-target optimization.
*   **Chips:** Used for niche-coding (e.g., "Math - Purple", "Science - Teal"). Chips should have a light tinted background of the niche color with high-contrast text.
*   **Lists:** High-density rows with `Body-MD` text. Use 16px vertical padding. Include chevron icons to indicate drill-down capability.
*   **Cards:** The primary vehicle for data. Cards should be flat with a `Soft Gray` background or a thin 1px border.
*   **Input Fields:** Bottom-aligned labels or floating labels to maximize vertical space. Use a 2px Deep Purple bottom border on focus.
*   **Progress Indicators:** Linear progress bars using the niche colors to show course completion or grade averages.
*   **Floating Action Button (FAB):** A Deep Purple FAB is used for the most frequent student action (e.g., "Add Task" or "Check In").