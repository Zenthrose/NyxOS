#ifndef _HRM_H
#define _HRM_H

#include <linux/types.h>

// HRM State Structure
struct hrm_state {
    struct drm_device *drm_dev;
    struct drm_gem_object *weight_bo;
    void *weight_data;
    size_t weight_size;
    unsigned long entropy_seed;
    // Layers for hierarchical reasoning
    void *layers_data;
    size_t num_layers;
};

// Function prototypes
int hrm_generate_weights(struct hrm_state *state);
int hrm_ingest_kernel_stream(struct hrm_state *state, void *data, size_t len);
int hrm_alloc_vram_bo(struct hrm_state *state, size_t size);
int hrm_lazy_migrate_vram(struct hrm_state *state);
int hrm_forward_pass(struct hrm_state *state, void *input, size_t input_size, void *output, size_t output_size);

#endif