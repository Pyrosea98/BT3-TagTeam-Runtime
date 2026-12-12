# 1 "/src/src/sys/list.c"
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
# 1 "/src/src/sys/list.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/list.c" 2
# 1 "include/sys/list.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/list.h" 2


typedef struct ListNode {
               struct ListNode * __ptr32 __uptr prev;
               struct ListNode * __ptr32 __uptr next;
} ListNode;





typedef struct List {
               ListNode * __ptr32 __uptr head;
               ListNode * __ptr32 __uptr tail;
               union { s32 count; ListNode * __ptr32 __uptr countAlias; };
} List;


typedef struct SListNode {
               struct SListNode * __ptr32 __uptr next;
} SListNode;


typedef struct SList {
               SListNode * __ptr32 __uptr head;
               SListNode * __ptr32 __uptr tail;
               union { s32 count; SListNode * __ptr32 __uptr countAlias; };
} SList;

void List_Copy(List *dst, List *src);
void SList_Copy(SList *dst, SList *src);

void List_Init(List *list);
ListNode *List_GetHead(List *list);
ListNode *List_GetTail(List *list);
s32 List_GetCount(List *list);
void List_PushFront(List *list, ListNode *node);
void List_PushBack(List *list, ListNode *node);
void List_PrependList(List *list, List *other);
void List_AppendList(List *list, List *other);
s32 List_InsertBefore(List *list, ListNode *pos, ListNode *node);
s32 List_InsertAfter(List *list, ListNode *pos, ListNode *node);
ListNode *List_Remove(List *list, ListNode *node);
ListNode *List_PopFront(List *list);
ListNode *List_PopBack(List *list);
ListNode *List_GetPrev(ListNode *node);
ListNode *List_GetNext(ListNode *node);
s32 List_Contains(List *list, ListNode *node);

void SList_Init(SList *list);
SListNode *SList_GetHead(SList *list);
SListNode *SList_GetTail(SList *list);
s32 SList_GetCount(SList *list);
void SList_PushFront(SList *list, SListNode *node);
void SList_PushBack(SList *list, SListNode *node);
void SList_PrependList(SList *list, SList *other);
void SList_AppendList(SList *list, SList *other);
SListNode *SList_PopFront(SList *list);
SListNode *SList_GetNext(SListNode *node);
s32 SList_Contains(SList *list, SListNode *node);
# 3 "/src/src/sys/list.c" 2


void List_Copy(List *dst, List *src) {
    dst->head = src->head;
    dst->tail = src->tail;
    dst->count = src->count;
}


void SList_Copy(SList *dst, SList *src) {
    dst->head = src->head;
    dst->tail = src->tail;
    dst->count = src->count;
}


void List_Init(List *list) {
    list->head = 0;
    list->tail = 0;
    list->count = 0;
}


ListNode *List_GetHead(List *list) {
    ListNode * __ptr32 __uptr node = 0;

    if (list != 0) {
        node = list->head;
    }
    return node;
}


ListNode *List_GetTail(List *list) {
    ListNode * __ptr32 __uptr node = 0;

    if (list != 0) {
        node = list->tail;
    }
    return node;
}


s32 List_GetCount(List *list) {
    s32 count = 0;

    if (list != 0) {
        count = list->count;
    }
    return count;
}


void List_PushFront(List *list, ListNode *node) {
    if (list->head != 0) {
        list->head->prev = node;
        node->prev = 0;
        node->next = list->head;
        list->head = node;
    } else {
        list->head = node;
        list->tail = node;
        node->prev = 0;
        node->next = 0;
    }
    list->count++;
}


void List_PushBack(List *list, ListNode *node) {
    if (list->head != 0) {
        list->tail->next = node;
        node->prev = list->tail;
        node->next = 0;
        list->tail = node;
    } else {
        list->head = node;
        list->tail = node;
        node->prev = 0;
        node->next = 0;
    }
    list->count++;
}


void List_PrependList(List *list, List *other) {
    ListNode * __ptr32 __uptr head = other->head;
    ListNode * __ptr32 __uptr tail = other->tail;
    s32 count = other->count;

    if (count != 0) {
        if (list->head != 0) {
            list->head->prev = tail;
            tail->next = list->head;
            list->head = head;
            list->count += count;
        } else {
            List_Copy(list, other);
        }
        List_Init(other);
    }
}


void List_AppendList(List *list, List *other) {
    ListNode * __ptr32 __uptr head = other->head;
    ListNode * __ptr32 __uptr tail = other->tail;
    s32 count = other->count;

    if (count != 0) {
        if (list->head != 0) {
            list->tail->next = head;
            head->prev = list->tail;
            list->tail = tail;
            list->count += count;
        } else {
            List_Copy(list, other);
        }
        List_Init(other);
    }
}


s32 List_InsertBefore(List *list, ListNode *pos, ListNode *node) {
    if (pos != 0) {
        if (list->head == pos) {
            List_PushFront(list, node);
        } else {
            node->prev = pos->prev;
            node->next = pos;
            if (pos->prev != 0) {
                pos->prev->next = node;
            }
            pos->prev = node;
            list->count++;
        }
    }
}


s32 List_InsertAfter(List *list, ListNode *pos, ListNode *node) {
    if (pos != 0) {
        if (list->tail == pos) {
            List_PushBack(list, node);
        } else {
            node->prev = pos;
            node->next = pos->next;
            if (pos->next != 0) {
                pos->next->prev = node;
            }
            pos->next = node;
            list->count++;
        }
    }
}


ListNode *List_Remove(List *list, ListNode *node) {
    if (node != 0) {
        ListNode * __ptr32 __uptr prev = node->prev;
        ListNode * __ptr32 __uptr next = node->next;

        if (prev == 0) {
            list->head = next;
        } else {
            prev->next = next;
        }
        if (next == 0) {
            list->tail = prev;
        } else {
            next->prev = prev;
        }
        node->next = 0;
        node->prev = 0;
        list->count--;
    }
    return node;
}


ListNode *List_PopFront(List *list) {
    return List_Remove(list, list->head);
}


ListNode *List_PopBack(List *list) {
    return List_Remove(list, list->tail);
}


ListNode *List_GetPrev(ListNode *node) {
    ListNode * __ptr32 __uptr prev = 0;

    if (node != 0) {
        prev = node->prev;
    }
    return prev;
}


ListNode *List_GetNext(ListNode *node) {
    ListNode * __ptr32 __uptr next = 0;

    if (node != 0) {
        next = node->next;
    }
    return next;
}


s32 List_Contains(List *list, ListNode *node) {
    s32 found = 0;
    ListNode * __ptr32 __uptr cur;

    for (cur = List_GetHead(list); cur != 0; cur = List_GetNext(cur)) {
        if (cur == node) {
            found = 1;
            break;
        }
    }
    return found;
}


void SList_Init(SList *list) {
    list->head = 0;
    list->tail = 0;
    list->count = 0;
}


SListNode *SList_GetHead(SList *list) {
    SListNode * __ptr32 __uptr node = 0;

    if (list != 0) {
        node = list->head;
    }
    return node;
}


SListNode *SList_GetTail(SList *list) {
    SListNode * __ptr32 __uptr node = 0;

    if (list != 0) {
        node = list->tail;
    }
    return node;
}


s32 SList_GetCount(SList *list) {
    s32 count = 0;

    if (list != 0) {
        count = list->count;
    }
    return count;
}


void SList_PushFront(SList *list, SListNode *node) {
    if (list->head != 0) {
        node->next = list->head;
    } else {
        list->tail = node;
        node->next = 0;
    }
    list->head = node;
    list->count++;
}


void SList_PushBack(SList *list, SListNode *node) {
    if (list->tail != 0) {
        list->tail->next = node;
    } else {
        list->head = node;
    }
    node->next = 0;
    list->tail = node;
    list->count++;
}


void SList_PrependList(SList *list, SList *other) {
    SListNode * __ptr32 __uptr head = other->head;
    SListNode * __ptr32 __uptr tail = other->tail;
    s32 count = other->count;

    if (count != 0) {
        if (list->head != 0) {
            tail->next = list->head;
            list->head = head;
            list->count += count;
        } else {
            SList_Copy(list, other);
        }
        SList_Init(other);
    }
}


void SList_AppendList(SList *list, SList *other) {
    SListNode * __ptr32 __uptr head = other->head;
    SListNode * __ptr32 __uptr tail = other->tail;
    s32 count = other->count;

    if (count != 0) {
        if (list->tail != 0) {
            list->tail->next = head;
            list->tail = tail;
            list->count += count;
        } else {
            SList_Copy(list, other);
        }
        SList_Init(other);
    }
}


SListNode *SList_PopFront(SList *list) {
    SListNode * __ptr32 __uptr node = 0;

    if (list->head != 0) {
        node = list->head;
        list->head = node->next;
        if (list->head == 0) {
            list->tail = 0;
        }
        node->next = 0;
        list->count--;
    }
    return node;
}


SListNode *SList_GetNext(SListNode *node) {
    SListNode * __ptr32 __uptr next = 0;

    if (node != 0) {
        next = node->next;
    }
    return next;
}


s32 SList_Contains(SList *list, SListNode *node) {
    s32 found = 0;
    SListNode * __ptr32 __uptr cur;

    for (cur = SList_GetHead(list); cur != 0; cur = SList_GetNext(cur)) {
        if (cur == node) {
            found = 1;
            break;
        }
    }
    return found;
}
