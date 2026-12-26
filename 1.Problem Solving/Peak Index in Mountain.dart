class Solution {
  int peakIndexInMountainArray(List<int> arr) {
    // 1 aur length - 2 se shuru karein taake mid - 1 aur mid + 1 kabhi out of bounds na hon
    int start = 1;
    int end = arr.length - 2;

    while (start <= end) {
      int mid = start + (end - start) ~/ 2;
      if (arr[mid - 1] < arr[mid] && arr[mid] > arr[mid + 1]) {
        return mid;
      } else if (arr[mid - 1] < arr[mid]) {
        start = mid + 1;
      } else {
        end = mid - 1;
      }
    }

    return -1;
  }
}
