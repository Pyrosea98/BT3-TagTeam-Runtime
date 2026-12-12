# 1 "/src/src/sys/queue.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 395 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "port/include/port_libm.h" 1




float Port_sinf(float);
float Port_cosf(float);
float Port_tanf(float);
float Port_asinf(float);
float Port_acosf(float);
float Port_atanf(float);
float Port_sqrtf(float);
float Port_floorf(float);
float Port_ceilf(float);
float Port_fabsf(float);
float Port_expf(float);
float Port_logf(float);
float Port_atan2f(float, float);
float Port_powf(float, float);
float Port_fmodf(float, float);
double Port_pow(double, double);
# 2 "<built-in>" 2
# 1 "port/include/port_compat.h" 1
# 13 "port/include/port_compat.h"
typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;
typedef long long s64;
typedef unsigned long long u64;
typedef float f32;
# 3 "<built-in>" 2
# 1 "/src/src/sys/queue.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/queue.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 3 "/src/src/sys/queue.c" 2
# 1 "include/sys/queue.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/queue.h" 2


typedef struct QueueNode {
               struct QueueNode * __ptr32 __uptr next;
               void * __ptr32 __uptr value;
} QueueNode;


typedef struct Queue {
               s32 capacity;
               QueueNode * __ptr32 __uptr nodes;
               QueueNode * __ptr32 __uptr freeList;
               QueueNode * __ptr32 __uptr head;
               s32 used;
} Queue;

QueueNode *Queue_AllocNode(Queue *queue);
QueueNode *Queue_GetTail(Queue *queue);
void Queue_Init(Queue *queue, s32 capacity);
void Queue_Destroy(Queue *queue);
void Queue_Clear(Queue *queue);
void *Queue_Push(Queue *queue, void *value);
void *Queue_Peek(Queue *queue);
void *Queue_Pop(Queue *queue);
s32 Queue_Count(Queue *queue);
# 4 "/src/src/sys/queue.c" 2

extern void *memset(void *dst, s32 value, u32 size);


QueueNode *Queue_AllocNode(Queue *queue) {
    QueueNode * __ptr32 __uptr node;

    if (queue->freeList != 0) {
        node = queue->freeList;
        queue->freeList = node->next;
    } else if (queue->used < queue->capacity - 1) {
        node = &queue->nodes[queue->used++];
    } else {
        return 0;
    }
    return node;
}


QueueNode *Queue_GetTail(Queue *queue) {
    QueueNode * __ptr32 __uptr tail = 0;
    QueueNode * __ptr32 __uptr node = queue->head;

    while (node != 0) {
        tail = node;
        node = node->next;
    }
    return tail;
}


void Queue_Init(Queue *queue, s32 capacity) {
    memset(queue, 0, sizeof(Queue));
    queue->capacity = capacity;
    queue->nodes = Heap_Alloc(capacity * sizeof(QueueNode), 0x20, 0, 2);
    memset(queue->nodes, 0, queue->capacity * sizeof(QueueNode));
}


void Queue_Destroy(Queue *queue) {
    if (queue->nodes != 0) {
        Heap_Free(queue->nodes);
        queue->nodes = 0;
    }
}


void Queue_Clear(Queue *queue) {
    queue->freeList = 0;
    queue->head = 0;
    queue->used = 0;
}


void *Queue_Push(Queue *queue, void *value) {
    QueueNode * __ptr32 __uptr node = Queue_AllocNode(queue);
    QueueNode * __ptr32 __uptr tail;

    if (node == 0) {
        return 0;
    }
    if (value != 0) {
        node->value = value;
    }
    tail = Queue_GetTail(queue);
    if (tail == 0) {
        queue->head = node;
    } else {
        tail->next = node;
    }
    node->next = 0;
    return node->value;
}


void *Queue_Peek(Queue *queue) {
    QueueNode * __ptr32 __uptr node = queue->head;
    void * __ptr32 __uptr value = 0;

    if (node != 0) {
        value = node->value;
    }
    return value;
}


void *Queue_Pop(Queue *queue) {
    QueueNode * __ptr32 __uptr node = queue->head;
    void * __ptr32 __uptr value = 0;

    if (node != 0) {
        if (node->next != 0) {
            queue->head = node->next;
            node->next = queue->freeList;
            queue->freeList = node;
        } else {
            queue->head = 0;
            node->next = queue->freeList;
            queue->freeList = node;
        }
        value = node->value;
    }
    return value;
}


s32 Queue_Count(Queue *queue) {
    s32 count = 0;
    QueueNode * __ptr32 __uptr node = queue->head;
    QueueNode * __ptr32 __uptr next;

    if (node != 0) {
        do {
            next = node->next;
            count++;
            node = next;
        } while (next != 0);
    }
    return count;
}
