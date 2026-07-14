package com.Smarttutor.model;

import java.io.*;
import java.util.*;

public class TutorBST {
    private class Node {
        Tutor tutor;
        Node left, right;

        Node(Tutor tutor) {
            this.tutor = tutor;
            left = right = null;
        }
    }

    private Node root;
    private String filePath;
    private boolean loadingFromFile = false;

    public TutorBST(String filePath) {
        this.filePath = filePath;
        root = null;
        loadFromFile();
    }

    public void insert(Tutor tutor) {
        root = insertRec(root, tutor);
        if (!loadingFromFile) {
            saveToFile();
        }
    }

    private Node insertRec(Node root, Tutor tutor) {
        if (root == null) {
            root = new Node(tutor);
            return root;
        }

        if (tutor.getName().compareTo(root.tutor.getName()) < 0)
            root.left = insertRec(root.left, tutor);
        else if (tutor.getName().compareTo(root.tutor.getName()) > 0)
            root.right = insertRec(root.right, tutor);

        return root;
    }

    public List<Tutor> inOrderList() {
        List<Tutor> tutors = new ArrayList<>();
        inOrderRec(root, tutors);
        return tutors;
    }

    private void inOrderRec(Node root, List<Tutor> tutors) {
        if (root != null) {
            inOrderRec(root.left, tutors);
            tutors.add(root.tutor);
            inOrderRec(root.right, tutors);
        }
    }

    private void loadFromFile() {
        loadingFromFile = true;
        System.out.println("Loading tutors from: " + filePath);
        File file = new File(filePath);

        if (!file.exists()) {
            try {
                file.getParentFile().mkdirs();
                file.createNewFile();
            } catch (IOException e) {
                e.printStackTrace();
            }
            loadingFromFile = false;
            return;
        }

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] tutorData = line.split(",");
                Tutor tutor;
                if (tutorData.length == 5) {
                    // New format: name,password,email,role
                    tutor = new Tutor(
                            tutorData[0].trim(),
                            tutorData[1].trim(),
                            tutorData[2].trim(),
                            tutorData[3].trim()
                    );
                    tutor.setSubject(tutorData[4].trim());
                } else if (tutorData.length == 3) {
                    // Old format: name,email,subject
                    tutor = new Tutor(
                            tutorData[0].trim(),
                            tutorData[1].trim(),
                            tutorData[2].trim()
                    );
                } else {
                    continue; // skip invalid lines
                }
                root = insertRec(root, tutor);
                System.out.println("Loaded Tutor: " + tutor);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        loadingFromFile = false;
    }

    private void saveToFile() {
        System.out.println("Saving tutors to: " + filePath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(filePath))) {
            saveRec(root, writer);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void saveRec(Node root, BufferedWriter writer) throws IOException {
        if (root != null) {
            saveRec(root.left, writer);
            writer.write(root.tutor.toString());  // Uses the toString() we defined
            writer.newLine();
            saveRec(root.right, writer);
        }
    }
}