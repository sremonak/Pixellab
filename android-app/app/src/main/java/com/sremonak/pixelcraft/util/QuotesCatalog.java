package com.sremonak.pixelcraft.util;

import java.util.LinkedHashMap;
import java.util.Map;

public class QuotesCatalog {

    public static Map<String, String[]> getCategories() {
        Map<String, String[]> map = new LinkedHashMap<>();

        map.put("বাংলা উক্তি (Bengali)", new String[]{
                "স্বপ্ন সেটা নয় যা তুমি ঘুমিয়ে দেখো,\nস্বপ্ন সেটাই যা তোমাকে ঘুমাতে দেয় না।",
                "কঠোর পরিশ্রম কখনো বৃথা যায় না,\nসাফল্য একদিন আসবেই।",
                "নিজের ওপর বিশ্বাস রাখো,\nঅসম্ভব বলে কিছুই নেই।",
                "প্রতিটি নতুন সকাল একটি নতুন সম্ভাবনার শুরু।",
                "ধৈর্য ধরো, সময়ের সাথে সব সুন্দর হয়ে ওঠে।",
                "সৃষ্টিশীলতা মানেই নতুন কিছু ভাবার সাহস।"
        });

        map.put("Motivation", new String[]{
                "DREAM BIG.\nWORK HARD.\nSTAY FOCUSED.",
                "Turn your obstacles into stepping stones.",
                "Consistency beats talent when talent stops trying.",
                "Start where you are. Use what you have. Do what you can.",
                "Your future is created by what you do today, not tomorrow.",
                "Stay hungry. Stay foolish."
        });

        map.put("Success & Hustle", new String[]{
                "SILENCE THE DOUBTERS\nWITH YOUR RESULTS.",
                "Build in silence. Let excellence make the noise.",
                "Great things never come from comfort zones.",
                "Discipline is choosing between what you want now and what you want most.",
                "Small daily improvements lead to stunning results."
        });

        map.put("Creativity & Art", new String[]{
                "DESIGN IS INTELLIGENCE\nMADE VISIBLE.",
                "Every canvas is a journey all its own.",
                "Simplicity is the ultimate sophistication.",
                "Creativity takes courage.",
                "Make something people remember."
        });

        map.put("Wisdom & Life", new String[]{
                "Be a voice, not an echo.",
                "In the middle of difficulty lies opportunity.",
                "What you think, you become.",
                "Gratitude turns what we have into enough.",
                "Peace begins with a quiet mind."
        });

        return map;
    }
}
