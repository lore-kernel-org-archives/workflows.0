Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058576;
	b=49/x3SVf9k6VsP5FggVcjxVHkv3dfI7rnMr0vcguZKRzzt91Cas+/jEgGeU57z2cNf7z
	 Jm9OVRa0q3O/k9CKm5R9O0tj8fpESGT0/P9oc9E0kp03C8S1srIgE06Xm1vS+1trgiCAg
	 uxMCiKCB+Hw9fKhXt8VWNOR7kNTBG8jooNVWCIXGSnCuTlhXIGCJ5uovhyEjfqAqTMLB4
	 tCPU+Em9G3FBT3GMjaf+q/kPNVRRY0sAfLapeix026e3LRWx7HgQ+e+nt7ZsWO3J1AayN
	 LMwtXEr2S0hPYJRgEy4gttOvupTTe6K6kevICwmxy6ICVY7Vgfi+72GEiMAHxiQHp5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058576;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=lg135GLZDVhix4Lf8z3Z2vXVwmU7x45E6wV/ttqwaeE=;
	b=4cvGue6/CfigPMWshBNIoZO4YTyb6HeRFaavHcoO7gKdyp9j3Tfv/SXci1glCH2CvXlQ
	 Eee6wwPONIAPWReyv7IJiMKseOEDSNEdLSk5dnC2JASb7LB21bIR9qcS4HNjEyGRum6/t
	 +O5mm0KqubnBpGBjYK0lJXaCXf3ShMkC5j2tvGoo69igL7bLoBecklRqLAfdKGgS7KYQK
	 vkBpMKXJuEvzNspIX0Vj277Dj/VtsixtxyHa4VZZESE/t97MjJP5c19iJeKfCIjuseeXr
	 pPQSgV/qTybXriZwwp0ySOtigu3XRNjZr4wF5QDsSZHSIEyKFPkVqZ62aBqh/ir+4jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UALsBf1n;
	arc=none smtp.remote-ip=91.218.175.186
Received: from mta0.migadu.com (out-186.mta0.migadu.com [91.218.175.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D57D606A31D
	for <workflows@vger.kernel.org>; Sat, 12 Dec 2026 06:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D57D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UALsBf1n
X-Envelope-To: workflows@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GD++WwVGYw/+948jnZAJ+jUR10oikQlBzqqdprf8ZzI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797058573; v=1; x=1797663373;
 b=UALsBf1nPIc0yFka9QgZczN9Au1IbYOxu5gTbTm2AeHGeZxjV8ZSIkNmfoERRViji7eFKSGm
 Zt3wuuI2KfUVJoP6OWJEvXsu4OQnT8VkJCgVa4M4dIKDwRzDJUo2ZpANbIf73oPewuEQfHxdNKb
 W6BxlFpBS3Fq8Zximn+/Zt+o=
X-Envelope-To: workflows@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 409433ee95fdb656;
	Sat, 12 Dec 2026 06:56:12 +0000
X-Mizu-Trace-ID: 409433ee95fdb656
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 5/7] mm/page_ext: allocate page extensions early for
 SPARSEMEM
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CAG_fn=XB=yx4R_Jj5b+MCWjpZUCizRddGKKo9wa2wGj9g58W7Q@mail.gmail.com>
Date: Sat, 12 Dec 2026 14:55:51 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>,
 Chris Down <chris@chrisdown.name>,
 David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 Joerg Roedel <joerg.roedel@amd.com>,
 Lu Baolu <baolu.lu@linux.intel.com>,
 Pranjal Shrivastava <praan@google.com>,
 Ketan <ketan.kishore@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Sang-Heon Jeon <ekffu200098@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Sashiko <sashiko-bot@kernel.org>,
 kasan-dev@googlegroups.com,
 workflows@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <316CDD17-C6D8-4152-81D1-E892563A39A1@linux.dev>
References: <20261119065812.89959-1-songmuchun@bytedance.com>
 <20261119065812.89959-6-songmuchun@bytedance.com>
 <CAG_fn=XB=yx4R_Jj5b+MCWjpZUCizRddGKKo9wa2wGj9g58W7Q@mail.gmail.com>
To: Alexander Potapenko <glider@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 21:45, Alexander Potapenko <glider@google.com> =
wrote:
>=20
>> --- a/mm/mm_init.c
>> +++ b/mm/mm_init.c
>> @@ -2705,10 +2705,6 @@ void __init mm_core_init(void)
>>        build_all_zonelists(NULL);
>>        page_alloc_init_cpuhp();
>>        alloc_tag_sec_init();
>> -       /*
>> -        * page_ext requires contiguous pages,
>> -        * bigger than MAX_PAGE_ORDER unless SPARSEMEM.
>> -        */
> We probably need a comment here noting that page_ext_alloc() must run
> before kmsan_init_shadow() and memblock_free_all()
> Otherwise KMSAN will silently lose per-page metadata if someone
> reorders this later.

Will do.

>=20
> This patch also obsoletes some comments:
> https://elixir.bootlin.com/linux/v7.3.4/source/mm/page_ext.c#L55
> (boot-time SPARSEMEM page_ext is now allocated early, before
> memblock_free_all())
> =
https://elixir.bootlin.com/linux/v7.3.4/source/include/linux/page_ext.h#L1=
4
> (@offset is now computed in page_ext_alloc())
> https://elixir.bootlin.com/linux/v7.3.4/source/mm/mm_init.c#L2683
> (page_ext_init() no longer allocates tables via vmalloc)

I'll fix all the outdated comments here. Thanks for your report.

>=20
>=20
>>=20
>> -static void *__meminit alloc_page_ext(size_t size, int nid)
>> +static __ref void *alloc_page_ext(size_t size, int nid)
>> {
>>        void *addr;
>>=20
>> +       if (!slab_is_available()) {
>> +               addr =3D memblock_alloc_try_nid(size, PAGE_SIZE, =
__pa(MAX_DMA_ADDRESS),
>> +                                             =
MEMBLOCK_ALLOC_ACCESSIBLE, nid);
>=20
> This now runs before kmemleak_init(), so MEMBLOCK_ALLOC_ACCESSIBLE
> calls kmemleak_alloc_phys() for every 128 MiB section and takes an
> entry from kmemleak's static mem_pool (default 16000 entries).
>=20
> On a machine with ~2 TiB of RAM, that is enough to exhaust the pool
> and disable kmemleak permanently.

Make sense.

> I think we should use MEMBLOCK_ALLOC_NOLEAKTRACE here (matching
> memmap_alloc() in mm/mm_init.c) and drop kmemleak_free_part_phys() in
> free_page_ext().
>=20
>=20
>> +               if (addr)
>> +                       memmap_boot_pages_add(DIV_ROUND_UP(size, =
PAGE_SIZE));
>> +               return addr;
>> +       }
>> +
>>        addr =3D vzalloc_node(size, nid);
>>        if (addr)
>>                memmap_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
>> @@ -309,7 +305,7 @@ static int __meminit =
init_section_page_ext(unsigned long pfn, int nid)
>>        if (section->page_ext)
>>                return 0;
>>=20
>> -       table_size =3D page_ext_size * PAGES_PER_SECTION;
>> +       table_size =3D PAGE_ALIGN(page_ext_size * PAGES_PER_SECTION);
>>        base =3D alloc_page_ext(table_size, nid);
>=20
> We are unconditionally calling kmemleak_not_leak(base) right below.
> If we go with MEMBLOCK_ALLOC_NOLEAKTRACE above, we won't need it for
> `base` allocated in alloc_page_ext() on the memblock_alloc_try_nid()
> path - only on the vzalloc_node() path.

This could simplify the code a bit.

Thanks,
Muchun

