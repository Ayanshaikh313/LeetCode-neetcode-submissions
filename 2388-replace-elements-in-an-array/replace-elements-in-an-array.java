class Solution {
    public int[] arrayChange(int[] nums, int[][] operations) {
        int n = nums.length;
        for(int[] op:operations){
            int oldVal = op[0];
            int newVal = op[1];
            for(int i=0; i<n; i++){
                if(nums[i] == oldVal){
                   nums[i] = newVal;
                   break;
                }
            }
        }
        return nums;
    }
}