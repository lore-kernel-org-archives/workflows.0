Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002739;
	b=hYg+lg4KCW6qyuY5b5UoE89/cqMDbAZtmQsurTMWdSXs3wvdA07O2ssHlD5d+uuj0Th+
	 IqjRk7L2LkSSeMaaZ6/xUrCmonNw3CWX4qko6IQhXD0qER1J99Hs6GQ47GC8uPqm6w+zg
	 IHjkreTcLO1IMIIE5K2yrUkknzDm/WzoLB0wdHK/4Q5pBQq/tMfRRFIDNG2QKgL3x4+oG
	 4z9OHzAHaJrGiYlb/D9B9OV6xHBgoDjHelSZnTBdjWQ5YJcftjnOus22HnMzMkfBocUd/
	 qav3LWWzMkFAXuC19uttNF4XKDgoFyhNKBRBLFPtbfGJQMjMSjbyyuvH+pelSewtZAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
	b=cDWgpElnXIxt5tjT8Zb94skvMHnXmwy6nsKiB5kWlw+Ca1t/BCFCT0hpP6Iw7p7hwhQP
	 4fGWuaU8ig0Zqv97lAu7eoIb4u2MC9IyN/Yl8ghjdpu4TToScIufdw35irxCNsEr4z76u
	 Nd/yMLcKV4kiq/P9jzMYBAbuKkxx9st5JlCflpBXqLhK9DMm6dxIRYfUVY3PcN+7MxYET
	 lwlft4pGecLxbiUvUQISNl1fvQmMVzIDg9x1bZMaX4PopIgNxq6TFlY59XV+jEhL858/a
	 WB1zg7EBw+C1mprfKUhOfQQ7u9G3j8o80iAXpnNfsUo5PfuB0MMPYMeIellAAjR3Dcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q+d0qVMM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D38D606A325
	for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 15:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D38D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q+d0qVMM
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1070329c88.1
        for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 07:25:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002739; cv=none;
        d=google.com; s=arc-20260327;
        b=ILAIkDM9twef4DTkjtrsw0W+OrHEseVucx2hplXK1tmfMiO5GuWMdflIjigwAdkM3/
         MODg0qOk9kA1I88pbfu2qwLyZaon5GEWW/RFHWWX18RWZpSQ7xQ/TkuoKYAkzkTk5eTN
         ylKkzOWM/NXe9A9C1PSXk0/944++NnovU+fbLiOQjsek6AkfHb32TwruLkBPbhX0SSw0
         UD0IIY5XfcbbntZxD7M36b2pR0K249I/XhuO8E7YMPc7d7n3+ufQ6FlbsqbE+qf1CpCS
         SzlT5w14uNinMZ/TQ1lyLUTJ+SaAhap3KLzPQSIxT2icRFTXoYovsMQgRK9QAMnfXBJX
         FZfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        fh=5e+DkjpfQEw3oC5nIa3WGIeJ5gCTj+qEOqVqNxMdl6s=;
        b=OenLOjKsu4ULbspSIvuOEd+dzjvpAGdpAH5n6Rka7lxIOnwiO6qEC1NRPBfJsyu/I+
         EpQHUVfTxNbv0N/jwwtBnu19p3XPE/YzqoczcQCuB64fZkVLXYkna3eqv5lSRISo9plg
         b7vcFrZeU3pRa8KmYYttWZ9e6GacIA+/g84VQyTNrIhv4ELsgNoAVwYTlnzdM+n6PY39
         oBrYS9hfqRwl7VTcM5/oX9LNZTD51xrCBo750BswDr4jNWX0UITg4UfJPctI9fL2RzNR
         f5TGj7X1TIWLafOn5aoGllFoin4Qu57to/iMwqBNGdN4YsioDcE7XZr50dCaQJwyiGEU
         JVuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797002739; x=1797607539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        b=Q+d0qVMMHoYdBYecGePPymb0FurY9go1DGLQWCDWnYLVuCblxDjMDAtHYVnpCjPCLg
         0xYia8upsKumNYj992tQnEmXamEJOKJcSROGmaDmWJv97DdsdLDWh83HhlJvt6OkJGJP
         FZyX+u68Xi98VUqdtDmUKgZXzxU2BQTATCtd9fah0ySr7S1Tgw2EhNlNLvF0H8xJyoCy
         94d5jk/qUZllsG9MvBd/gLcLnvhojaO/3jdsYobEgFrLIt/AzT7NhlWIdEN+rTgOAP8V
         aAuDW1Rhn6t46TFjdR8yUfALoyESA/3glVtRx4IA0D0NNDpO8dd075M+WbF0+b13UZ09
         OkDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002739; x=1797607539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        b=QA467Tp1EnLeBNkH0XsScMwERyZYIvjOpe1yVauQSpLV77uw4Qn9VE/eFV6RxilMw5
         s1pGUpE90c6HG01jrK/q2N9MOX7/KmMGgqAkWzVvZyqE+GO+6m22DHLuXbIuFx45aX0d
         ZS4yUiMHzGTrRrf/McERhwpr58F5NPCXiZfZxIPkgYDzQO0qNWEuXTbNUTA+nCUiCso6
         X2O32BG1zS//Dh1aqbfz8eZd8y+h9WwAmFAR1/Zh4iIk/DbcURj2FDG598JqCgAcbCpN
         Ypcp9LtQaCSZSnUUg++nnI6k5d932HE0k/Sst9ALaIrKPucNLLSXDFCjPdLMJ8U2lXsl
         rkig==
X-Forwarded-Encrypted: i=1; AL+hErE1X2w/3VU6oBd3aSzNhqy+6dJKxMT9qY6RsHJF6S6ntK9tUhVV3P5wkvuO4SjLdXD4vm08qdPCh3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eeL02Ck7FlaK0cBT3HvsUcCuKbxdvjhQ9FSKpmCww/xiYJduu
	7Eob6jXGyUuBnmaF9Izwu34G8BlVDhFWJZOMibuEdRlcl9Ye4edS8NdSOZOr9Pbn4zrf93LfH5i
	b2OdB07mX6c+XywTvnH9sSN5I4We+lckKZg0wrIb+
X-Gm-Gg: AZFdTZdkYFYnsm4e2iXyqY8lXjUX72rEDeO75ULLIaUgBCa/IyJbhc4B1dwXI3iiO/1
	5H5pziL5usOLAt8NmihNWolxA8vkIvGmEGdIph599da7Kqw0FRZpJI87OuMeylbZjnSnRUlf0ua
	qYEZ6tp8J56CuquSAD4+69ElOR5nFi1lDxHvfvu/cTE0d7Gam9V28kDpl4c4ftRv67hWlAkM5LP
	v4V/6QctpOfOI5sLtmnnKQ28LLRVquWZN64ToWKS6J+uCwL7ssEOa+FVteG14ZEoGOCTIjrCBgm
	ZqETyJe06Q/gXuymiVXM06LdNaP0LX8vTFVEbYOGDReUosrkCA9GMLnsk2Pv2yWJ025NMYpk7ql
	3MykU7o/YZR+kQb6WK9M6Wr978di0RnfbQL36WhPuk1lWwer/xQxBEA6xGe+tO3WzoY8SQBnawE
	kUnIvC3OqYljeW
X-Received: by 2002:a05:701b:451a:10b0:136:c443:80e5 with SMTP id
 a92af1059eb24-1b614e7e302mr2212167c88.6.1797002737816; Fri, 11 Dec 2026
 07:25:37 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-1-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 16:25:00 +0100
X-Gm-Features: Aa3M54oXBOBV4WP_8gbKD2eM8GeO7D2k5DVxcSNaJpFjNmjP9qVGtdNKGM1Uosc
Message-ID: <CAG_fn=V94+4RdrwOp5TzsLyd__0XVdwXHvaHkeVLq0QQLZ2t8g@mail.gmail.com>
Subject: Re: [PATCH v3 0/7] KMSAN: Move per-page metadata out of struct page
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 7:59=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> This series fixes a KMSAN metadata-loss bug triggered when boot-time
> gigantic HugeTLB pages reinitialize their page descriptors after
> kmsan_init_shadow(). KMSAN currently stores each page's shadow and
> origin pointers in struct page, so the later initialization drops the
> metadata mappings and leaves their backing pages unreachable.
>
> Preserving the pointers around the HugeTLB initialization would add
> KMSAN-specific state handling to the memmap path. Moving
> kmsan_init_shadow() later is not viable either, because it allocates
> metadata from memblock while gigantic page descriptors are initialized
> after memblock teardown.
>
> Move the metadata pointers to page_ext instead. page_ext storage is
> independent of struct page contents and is made available before
> kmsan_init_shadow(), so later page-descriptor initialization cannot
> erase the mappings.
>
> The series first decouples KMSAN metadata access from its storage, then
> makes page_ext safe and available during early boot, and finally moves
> the metadata pointers. The move also shrinks struct page from 80 to 64
> bytes on x86-64 KMSAN builds, allowing HugeTLB Vmemmap Optimization to
> be used with KMSAN.

FWIW, I asked my friendly LLM to run a quick set of in-kernel and
userspace microbenchmarks under QEMU/KVM (4 vCPUs, 8 GiB RAM, KMSAN
enabled, median of 5 runs, lower is faster) to check whether moving
metadata to page_ext slows KMSAN down:

Workload          base      after 1/7   after 7/7   7/7 vs 1/7   7/7 vs bas=
e
direct_seq        664.5 ms   579.6 ms    616.8 ms      +6.4%        -7.2%
direct_rand      1021.5 ms   935.5 ms    893.7 ms      -4.5%       -12.5%
kmalloc           435.9 ms   346.3 ms    375.2 ms      +8.4%       -13.9%
alloc_free       6738.8 ms  5511.6 ms   5710.0 ms      +3.6%       -15.3%
mmap_fault       1133.2 ms   952.1 ms    985.4 ms      +3.5%       -13.0%
pipe              178.6 ms   159.0 ms    163.6 ms      +2.9%        -8.4%
stat             8679.6 ms  7094.5 ms   7363.7 ms      +3.8%       -15.2%
fork              967.6 ms   836.5 ms    899.2 ms      +7.5%        -7.1%

(direct_seq: 16 MiB sequential x100; direct_rand: 64 MiB random, 2M ops;
kmalloc: 4096x256 B x250; alloc_free: 100k order-0 alloc/free;
mmap_fault: 64 MiB anon mmap+fault+munmap; pipe: 8192x4 KiB write+read;
stat: 50k stat("/proc/self/stat"); fork: 200x fork+waitpid.)

Moving to page_ext adds 3-8% on most workloads (and is 4.5% faster on
scattered 64 MiB random accesses, likely due to better cacheline density of
16-byte page_ext entries vs 80-byte struct page), while patch 1/7's single
lookup speeds things up by 8-21%, so the full series is a net 7-15% win.

Overall the series looks good; once the kmemleak and HVO issues in
patches 5/7 and 7/7 are addressed I am happy to ack it.
