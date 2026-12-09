# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lester–Haddadin–Gripaios parity-variable minimality conjecture for two interchangeable pairs

## Original statement

    For an event $x=(p,q,a,b)$ with two interchangeable pairs, consider either the full domain $\Omega_{(pq)(ab)X}$ of forward-cone four-momenta or its collision subdomain $\Omega_{(pq)\to(ab)X}$. A family is sufficient on a domain if at least one of its observables is nonzero at every chiral event there. The paper gives a sufficient triple on each domain, namely $S$ on the full domain and $\widehat S$ on the collision domain.
    
    Prove the lower bound that makes these triples minimal. For each of the two domains $\Omega$ and every pair $f_1,f_2$ of real observables that are continuous, invariant under the specified symmetries, and parity odd on $\Omega$, show that there is a chiral event $x\in\Omega$ with
    $$
    f_1(x)=f_2(x)=0.
    $$
    Together with the exhibited triples, this gives minimum cardinality three on each domain.

## Source or original work

    Christopher G. Lester, Ward Haddadin, and Ben Gripaios, Lorentz and permutation invariants of particles III: constraining non-standard sources of parity violation, arXiv:2008.05206v6 (2022). Int. J. Mod. Phys. A 37(16), 2250093. DOI 10.1142/S0217751X22500932. §2.9, p. 9, the bullet beginning “No claim is made that either set S or Ŝ is globally minimal”. The v6 TeX source is introduction.tex, lines 103–104.

## Definitions and assumptions

    The ambient event space is $E=(\mathbb{R}^4)^4$. For $u=(u_0,\mathbf u)$ and $v=(v_0,\mathbf v)$ write $u\cdot v=u_0v_0-\mathbf u\cdot\mathbf v$ and $u^2=u\cdot u$. The full domain consists of events for which each of $p,q,a,b$ lies in the closed forward cone $u_0\ge 0$, $\|\mathbf u\|^2\le u_0^2$, including the zero four-vector. The collision subdomain adds $p^2q^2<(p\cdot q)^2$.
    
    The symmetry group is $SO^+(1,3)\times S_2\times S_2$. A matrix $\Lambda\in SO^+(1,3)$ satisfies $\Lambda^{\mathsf T}\eta\Lambda=\eta$, $\det\Lambda=1$, and $\Lambda_{00}>0$, with $\eta=\operatorname{diag}(1,-1,-1,-1)$. The same $\Lambda$ acts on all four momenta. The two permutation factors independently interchange $p,q$ and $a,b$. Parity $\mathcal P$ fixes energies and negates spatial momenta. An event $x$ is chiral if no allowed symmetry $g$ satisfies $g x=\mathcal P x$.
    
    Each $f_i$ is a function $E\to\mathbb R$ continuous on $\Omega$ for the topology inherited from $E$. For all $x\in\Omega$ and all allowed $g$, it satisfies $f_i(g x)=f_i(x)$ and $f_i(\mathcal P x)=-f_i(x)$.
