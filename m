Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057631;
	b=vKP/9lXt4Mx58cX+zV/28uJwUlUavqvCdyrThd6XwQF3ZWiHMDqmFc1NEszuWMQIzP3P
	 /wVMltshs7OsnQ7wCG72z3zs9/DhCrpLWOfwvBxaqqI1U8tKoiYNB2k1eU7/RCvnM5rbT
	 0EUK1TqWZOFJdRe3jg5+68eGGL2glirj7Sm82nE2mFcTRNPLfMHXdAusyI11gavT0b6Ui
	 3ClsvxNDi7ubSjRH8PpanYK9RH/WNID61LwFgXQBDDcOgerR7hnnRbOH21BY7w3bf+Gqy
	 DDr11T4rr8UEiGHhECiRj9W/9d2UfMKXXmueuYZ2QGvoxNSwX9Xbc+27okscdSwtBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057631;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=VkV0F58G8yPGNLbOIe3NEQ4BXGf2zS8xpLQBLk603HA=;
	b=fvZ2LEyDmxBGId6xDdk1vWzmrvgUO9SBANl7FRpZQhpMy+dKdskofjd6rsDua8fhlBHD
	 fjrzxU6Tu8nhc0h2KP+bj+Su0Yi3PVGOIZyKueZUAxy7qToSA3AZk2DEyhwrU7TtjvHtD
	 yXZNHH3RS7U50vosUsCZRtCu2+SlZTBbEqL0p8HeELfYpx0GHZV/r2cXT2VFSh9sK4nXy
	 PplDbJg5IkamBTN8aTfz8V0IIMXyQZgEjWbAKjb8VLA8DhL47Zd7ZncMnl87z6VOHWOYo
	 wDxrulO4vEzFUno76sRy1Q+6Kzsb996Y3m/sH7IPSd1kgod7s4kMQlY8KGP5E8V4+Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LBL6Btkv;
	arc=none smtp.remote-ip=95.215.58.24
Received: from mta1.migadu.com (out-24.mta1.migadu.com [95.215.58.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A705F606A325
	for <workflows@vger.kernel.org>; Sat, 12 Dec 2026 06:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A705F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LBL6Btkv
X-Envelope-To: workflows@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1uLgt0iuy9dk6zIfttigifBbrditvJpavju4s8PWACI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797057628; v=1; x=1797662428;
 b=LBL6BtkvyU1jzKG4UW8vWGA9uxdayp9zDW2AfYzvBSWsDi2bFpHLCtDKV/83XFQFiH58bCx/
 EHqa2UTRtMpXJvXHaLHRadA4QCkAP0QEdZCllqmUs3IshckuwITNUDDu+KLDOQkH6IpvumQIp/2
 9IqsJxZGxeM4qHOFdTgIMntA=
X-Envelope-To: workflows@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 92d3134f428f3533;
	Sat, 12 Dec 2026 06:40:25 +0000
X-Mizu-Trace-ID: 92d3134f428f3533
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 6/7] mm/page_ext: inline unchecked page extension
 lookup
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CAG_fn=WeLXXmzTs-mWBuZuZEHWhaz9fNCvNyw8PYPwxygHFr-Q@mail.gmail.com>
Date: Sat, 12 Dec 2026 14:39:56 +0800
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
Message-Id: <1BF8F53D-9BA7-4DCC-A165-0594E1F2CCE9@linux.dev>
References: <20261119065812.89959-1-songmuchun@bytedance.com>
 <20261119065812.89959-7-songmuchun@bytedance.com>
 <CAG_fn=WeLXXmzTs-mWBuZuZEHWhaz9fNCvNyw8PYPwxygHFr-Q@mail.gmail.com>
To: Alexander Potapenko <glider@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 22:44, Alexander Potapenko <glider@google.com> =
wrote:
>=20
> On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song =
<songmuchun@bytedance.com> wrote:
>>=20
>> The KMSAN runtime needs an unchecked page extension lookup that can =
be
>> inlined into its uninstrumented compilation unit while page_ext.c =
remains
>> instrumented.
>>=20
>> Provide an inline lookup for this use case while keeping the existing =
RCU
>> checks for other callers.
>>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> Reviewed-by: Chris Down <chris@chrisdown.name>
>> Tested-by: Chris Down <chris@chrisdown.name>
>=20
> Reviewed-by: Alexander Potapenko <glider@google.com>

Thanks.

>=20
>> +static __always_inline struct page_ext *__page_ext_lookup(unsigned =
long pfn)
>=20
> Can we document the preconditions for __page_ext_lookup() above?
> (pfn must be valid, we must hold an RCU read-side lock or disable
> preemption on !PREEMPT_RT)

Will do.

>=20
> Also, since this helper is only used by mm/page_ext.c and
> mm/kmsan/shadow.c, would it make sense to keep it in mm/internal.h?
> I have no strong preference.

We've been working on cleaning up the internal.h file lately because
too many definitions from different modules keep getting moved into it.
Given that, I'd rather hold off on making this change so we don't let
it grow any further.

I think we could clean this in the future. We can add an internal file
specifically for page extension declarations, because I've noticed it's
not just this one function that's only used by MM (e.g. =
page_ext_alloc/init).

>=20
>> +{
>> +       struct mem_section *section =3D __pfn_to_section(pfn);
>> +       struct page_ext *page_ext =3D READ_ONCE(section->page_ext);
>> +
>> +       /*
>> +        * The sanity checks the page allocator does upon freeing a =
page can
>> +        * reach here before the page_ext arrays are allocated when =
feeding a
>> +        * range of pages to the allocator for the first time during =
bootup or
>> +        * memory hotplug.
>=20
> Is the "before the page_ext arrays are allocated" part still valid?

The doc should be updated.

Thanks,
Muhcun


