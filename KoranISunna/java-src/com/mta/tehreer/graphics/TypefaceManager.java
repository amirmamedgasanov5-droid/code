package com.mta.tehreer.graphics;

import com.mta.tehreer.internal.util.Preconditions;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/* loaded from: classes.dex */
public class TypefaceManager {
    private static boolean sorted;
    private static final HashMap<Object, Typeface> tags = new HashMap<>();
    private static final ArrayList<Typeface> typefaces = new ArrayList<>();

    private static class TypefaceComparator implements Comparator<Typeface> {
        private TypefaceComparator() {
        }

        @Override // java.util.Comparator
        public int compare(Typeface typeface, Typeface typeface2) {
            int compareToIgnoreCase = typeface.getFamilyName().compareToIgnoreCase(typeface2.getFamilyName());
            return compareToIgnoreCase == 0 ? typeface.getStyleName().compareToIgnoreCase(typeface2.getStyleName()) : compareToIgnoreCase;
        }
    }

    private TypefaceManager() {
    }

    public static void registerTypeface(Typeface typeface, Object obj) {
        Preconditions.checkNotNull(typeface, "typeface");
        synchronized (TypefaceManager.class) {
            boolean z = true;
            Preconditions.checkArgument(!typefaces.contains(typeface), "This typeface is already registered");
            if (obj != null) {
                if (tags.containsKey(obj)) {
                    z = false;
                }
                Preconditions.checkArgument(z, "This tag is already taken");
                tags.put(obj, typeface);
                typeface.tag = obj;
            }
            sorted = false;
            typefaces.add(typeface);
        }
    }

    public static void unregisterTypeface(Typeface typeface) {
        Preconditions.checkNotNull(typeface, "typeface");
        synchronized (TypefaceManager.class) {
            int indexOf = typefaces.indexOf(typeface);
            Preconditions.checkArgument(indexOf >= 0, "This typeface is not registered");
            typefaces.remove(indexOf);
            tags.remove(typeface.tag);
            typeface.tag = null;
        }
    }

    public static Typeface getTypeface(Object obj) {
        Typeface typeface;
        Preconditions.checkNotNull(obj, "tag");
        synchronized (TypefaceManager.class) {
            typeface = tags.get(obj);
        }
        return typeface;
    }

    public static Object getTypefaceTag(Typeface typeface) {
        Object obj;
        Preconditions.checkNotNull(typeface, "typeface");
        synchronized (TypefaceManager.class) {
            Preconditions.checkArgument(typefaces.contains(typeface), "This typeface is not registered");
            obj = typeface.tag;
        }
        return obj;
    }

    public static TypeFamily getTypeFamily(String str) {
        ArrayList arrayList = new ArrayList();
        synchronized (TypefaceManager.class) {
            sortTypefaces();
            Iterator<Typeface> it = typefaces.iterator();
            while (it.hasNext()) {
                Typeface next = it.next();
                if (next.getFamilyName().equalsIgnoreCase(str)) {
                    arrayList.add(next);
                }
            }
        }
        if (arrayList.size() > 0) {
            return new TypeFamily(str, arrayList);
        }
        return null;
    }

    public static Typeface getTypefaceByName(String str) {
        synchronized (TypefaceManager.class) {
            Iterator<Typeface> it = typefaces.iterator();
            while (it.hasNext()) {
                Typeface next = it.next();
                if (next.getFullName().equalsIgnoreCase(str)) {
                    return next;
                }
            }
            return null;
        }
    }

    public static List<TypeFamily> getAvailableFamilies() {
        TreeMap treeMap = new TreeMap(String.CASE_INSENSITIVE_ORDER);
        synchronized (TypefaceManager.class) {
            sortTypefaces();
            Iterator<Typeface> it = typefaces.iterator();
            while (it.hasNext()) {
                Typeface next = it.next();
                List list = (List) treeMap.get(next.getFamilyName());
                if (list == null) {
                    list = new ArrayList();
                    treeMap.put(next.getFamilyName(), list);
                }
                list.add(next);
            }
        }
        ArrayList arrayList = new ArrayList(treeMap.size());
        for (Map.Entry entry : treeMap.entrySet()) {
            arrayList.add(new TypeFamily((String) entry.getKey(), (List) entry.getValue()));
        }
        return Collections.unmodifiableList(arrayList);
    }

    public static List<Typeface> getAvailableTypefaces() {
        List<Typeface> unmodifiableList;
        synchronized (TypefaceManager.class) {
            sortTypefaces();
            unmodifiableList = Collections.unmodifiableList(new ArrayList(typefaces));
        }
        return unmodifiableList;
    }

    private static void sortTypefaces() {
        if (sorted) {
            return;
        }
        Collections.sort(typefaces, new TypefaceComparator());
        sorted = true;
    }
}
