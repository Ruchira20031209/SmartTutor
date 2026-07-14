package com.Smarttutor.service;

import com.Smarttutor.model.Tutor;
import com.Smarttutor.model.TutorBST;
import com.Smarttutor.util.StorageUtil;

import java.util.List;

public class TutorService {
    private TutorBST tutorBST;

    public TutorService() {
        this(StorageUtilFallback.getTutorsPath());
    }

    public TutorService(String filePath) {

        this.tutorBST = new TutorBST(filePath);
    }

    public void addTutor(Tutor tutor) {

        tutorBST.insert(tutor);
    }

    public List<Tutor> getAllTutorsList() {

        return tutorBST.inOrderList();
    }
    public List<Tutor> getTutorsSortedBySubject() {
        List<Tutor> tutorList = tutorBST.inOrderList(); // BST stores all tutors
        return mergeSortBySubject(tutorList);
    }
    private List<Tutor> mergeSortBySubject(List<Tutor> list) {
        if (list.size() <= 1) return list;

        int mid = list.size() / 2;
        List<Tutor> left = mergeSortBySubject(list.subList(0, mid));
        List<Tutor> right = mergeSortBySubject(list.subList(mid, list.size()));

        return merge(left, right);


    }

    private List<Tutor> merge(List<Tutor> left, List<Tutor> right) {
        List<Tutor> result = new java.util.ArrayList<>();
        int i = 0, j = 0;

        while (i < left.size() && j < right.size()) {
            String subjectLeft = left.get(i).getSubject() != null ? left.get(i).getSubject() : "";
            String subjectRight = right.get(j).getSubject() != null ? right.get(j).getSubject() : "";

            if (subjectLeft.compareToIgnoreCase(subjectRight) <= 0) {
                result.add(left.get(i++));
            } else {
                result.add(right.get(j++));
            }
        }

        while (i < left.size()) result.add(left.get(i++));
        while (j < right.size()) result.add(right.get(j++));

        return result;
    }

    private static class StorageUtilFallback {
        private static String getTutorsPath() {
            try {
                return StorageUtil.resolveDataFile("tutors.txt").toString();
            } catch (Exception e) {
                return "src/main/webapp/WEB-INF/tutors.txt";
            }
        }
    }



}
