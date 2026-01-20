#include "permutations.hpp"

#include <iostream>
#include <vector>
#include <numeric>

template <class It>
void
display(It first, It last, It end)
{
    std::cout << "[ ";
    if (first != last)
    {
        std::cout << *first;
        for (++first; first != last; ++first)
        {
            std::cout << ", " << *first;
        }
    }
    if (last != end)
    {
        std::cout << " | ";
        std::cout << *last;
        for (++last; last != end; ++last)
        {
            std::cout << ", " << *last;
        }
    }
    std::cout << " ]\n";
}


// functor called for each permutation.
class f
{
    unsigned len;
    std::uint64_t count;
public:
    explicit f(unsigned l) : len(l), count(0) {}

    template <class It>
        bool operator()(It first, It last)  // called for each permutation
        {
            ++count;
            display(first, last, std::next(last, len - std::distance(first, last)));
            return false;
        }

    operator std::uint64_t() const {return count;}
};

int main()
{
    const int r = 3;
    const int n = 5;
    std::vector<int> v(n);
    std::iota(v.begin(), v.end(), 1);
    std::uint64_t count = for_each_permutation(v.begin(),
                                               v.begin() + r,
                                               v.end(),
                                               f(v.size()));
	std::cout << "Found " << count << " permutations" << std::endl;
}

