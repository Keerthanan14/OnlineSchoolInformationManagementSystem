package model;

public class StudentCountInfo {
    private int maleCount;
    private int femaleCount;
    private int totalCount;

    public StudentCountInfo(int maleCount, int femaleCount, int totalCount) {
        this.maleCount = maleCount;
        this.femaleCount = femaleCount;
        this.totalCount = totalCount;
    }

    // Getters and Setters
    public int getMaleCount() {
        return maleCount;
    }

    public void setMaleCount(int maleCount) {
        this.maleCount = maleCount;
    }

    public int getFemaleCount() {
        return femaleCount;
    }

    public void setFemaleCount(int femaleCount) {
        this.femaleCount = femaleCount;
    }

    public int getTotalCount() {
        return totalCount;
    }

    public void setTotalCount(int totalCount) {
        this.totalCount = totalCount;
    }
}

