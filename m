Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893815;
	b=va/ZzYn8iaG9EElNXl55dJq/zwHkb9MkmBXFwlKFDoWlARe/TH9JoovbQvr24wI0mSUI
	 ijdtEJwIxYBf4+q1h8imw8zIBrdN0+JjW4qiNKD0QDL4m86GNNtD0+QGXw6Y5szm9hi6J
	 /zPOZf6JehLm3FCpA1jW5gKvkYxdIPPMmJU4v9TECZrc0q+nx1VU2RZZZ08OIet4Njr4p
	 LXV+xY2Wqklidxp+qGiIANzaRhMRPE8b6xL+5VxoesmOgK/TiPUzByCmfQDA8YM7H0Lbk
	 PERXqmxukopS0okPgvf8w9ap8GRc65WYAHa+sUo8kWHkHhOUQF3MApd3i18WYfwFFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893815;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=u7OIDwK4p8nI4WzGNY+8V5n4GMkee04JwFiq7d6No8o=;
	b=U48sVxlTEFm7/3O8nVLtTWgE4H1Z/FMirCaOMEkU16KLIxKmg8BlhNLUpOHKAOnQAfzs
	 wjdYx63PJOIKl2j3zzkndUJfTIudcTwe5xBJ03e9mAsSHnRT0Rw7a/ASEo2qMy1g2+oul
	 ccAFWjPHLPwD7kb5qrFaEIIUp0DzaeFhg27pvXnnFzl+KJUOMUy26qeBnZsYpPjIgpE66
	 cAcptYJUPVbls2QxbqdNxtg9JS6blN5nHC/uTlwkmUCa1HuymqnzlHjtKgNDIoowilh6i
	 hbO0aExIL5M3MppZfVKcSrEimZOWtNZ1BNhtMF/4tN9w2Ah+Cf3MJqUzo3uUAmxiB/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jtzHjGzt;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78B1606A327;
	Thu, 10 Dec 2026 09:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78B1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jtzHjGzt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=u7OIDwK4p8nI4WzGNY+8V5n4GMkee04JwFiq7d6No8o=;
	b=jtzHjGzt/MG8UVQsHpftUnuG5G373PjcOCXOPBRUKUalm/O9i/YvXm6V2HBrIH
	lTJCBz4eZqMA+QoenwSUG05SSHF51tLKILADYPf48HHYZYJXVk82qK/RH/trPWXV
	Kz6+b76gQGMWf7mBPVp5j9qmqB17APRcEYR9HiBhN7eoU=
Message-ID: <1458d809-4114-4944-b9f7-afc01a1f2f68@163.com>
Date: Thu, 10 Dec 2026 17:09:25 +0800
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] checkpatch: fix documented location of the BIT() macro
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: dwaipayanray1@gmail.com, lukas.bulwahn@gmail.com, corbet@lwn.net,
 joe@perches.com, skhan@linuxfoundation.org, rdunlap@infradead.org,
 workflows@vger.kernel.org, linux-doc@vger.kernel.org,
 Nianlei Jiang <nl@viewing.cc>
References: <20261210063256.1832615-1-18255117159@163.com>
 <20261210082338.GA1656552@killaraus.ideasonboard.com>
 <6f499121-d5ac-4e4e-b34d-aa0fe6aa4461@163.com>
 <20261210085418.GB1523100@killaraus.ideasonboard.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <20261210085418.GB1523100@killaraus.ideasonboard.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgAHwwpGbBprd29wKQ--.2748S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFy8urW5Xr43AF4kKF4xXrb_yoW5uF17pF
	WkZFySyF4Utr13KwnFq3W2gry2y3srWa1jgryjgFyruFnIqFnagF13Kr4Y9an7Z34rCa17
	Xr40ga4fCayjvF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U5DGOUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6waNMWsabEZKEgAA3S



On 12/10/26 16:54, Laurent Pinchart wrote:
> On Thu, Dec 10, 2026 at 04:47:31PM +0800, Hans Zhang wrote:
>> On 12/10/26 16:23, Laurent Pinchart wrote:
>>> On Thu, Dec 10, 2026 at 02:32:56PM +0800, Hans Zhang wrote:
>>>> Since commit 3945ff37d2f48 ("linux/bits.h: Extract common header for
>>>> vDSO"), the BIT() macro is defined in include/vdso/bits.h rather than
>>>> include/linux/bits.h, and its definition uses UL(1) instead of 1UL.
>>>>
>>>> Update the BIT_MACRO entry in checkpatch.rst to reference the correct
>>>> header and the current definition.
>>>>
>>>> Co-developed-by: Nianlei Jiang <nl@viewing.cc>
>>>> Signed-off-by: Nianlei Jiang <nl@viewing.cc>
>>>> Signed-off-by: Hans Zhang <18255117159@163.com>
>>>> ---
>>>>    Documentation/dev-tools/checkpatch.rst | 4 ++--
>>>>    1 file changed, 2 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/Documentation/dev-tools/checkpatch.rst b/Documentation/dev-tools/checkpatch.rst
>>>> index 6139a08c34cd8..f8813ba7dbbf3 100644
>>>> --- a/Documentation/dev-tools/checkpatch.rst
>>>> +++ b/Documentation/dev-tools/checkpatch.rst
>>>> @@ -794,9 +794,9 @@ Macros, Attributes and Symbols
>>>>    
>>>>      **BIT_MACRO**
>>>>        Defines like: 1 << <digit> could be BIT(digit).
>>>> -    The BIT() macro is defined via include/linux/bits.h::
>>>> +    The BIT() macro is defined via include/vdso/bits.h::
>>>
>>> That doesn't seem like a good idea.
>>
>> Hello Laurent,
>>
>> Thanks for the review.
>>
>> You're right — include/linux/bits.h is the header kernel code should
>> include; include/vdso/bits.h is only an internal detail of the vDSO
>> split and shouldn't be included directly. I'll keep the documentation
>> pointing at include/linux/bits.h and only fix the stale macro body
>> (1UL -> UL(1)) in v2.
>>
>>
>> I wonder if this is okay?
>>
>> diff --git a/Documentation/dev-tools/checkpatch.rst
>> b/Documentation/dev-tools/checkpatch.rst
>> index 6139a08c34cd8..99cb6fa0d90f6 100644
>> --- a/Documentation/dev-tools/checkpatch.rst
>> +++ b/Documentation/dev-tools/checkpatch.rst
>> @@ -796,7 +796,7 @@ Macros, Attributes and Symbols
>>        Defines like: 1 << <digit> could be BIT(digit).
>>        The BIT() macro is defined via include/linux/bits.h::
>>
>> -      #define BIT(nr)         (1UL << (nr))
>> +      #define BIT(nr)         (UL(1) << (nr))
> 
> It's not worth the time of reviewers or maintainers. This is exactly the
> kind of LLM-generated patch that can get @viewing.cc on my blocklist.
> 

Hi Laurent,

Understood — I'm withdrawing this patch and will not send a v2. Sorry
for the noise; I understand your point about low-value 
documentation-only changes.

For clarity: nl@viewing.cc is my colleague Nianlei Jiang, who is 
credited as Co-developed-by/Signed-off-by on this patch. The submission 
was sent by me, Hans Zhang, from my address.

I noticed this issue while looking at the definition of BIT(), not 
specifically looking for this patch. If it has no value, please ignore it.

Best regards,
Hans


>>      **CONST_READ_MOSTLY**
>>        When a variable is tagged with the __read_mostly annotation, it is a
>>
>>>>    
>>>> -      #define BIT(nr)         (1UL << (nr))
>>>> +      #define BIT(nr)         (UL(1) << (nr))
>>>>    
>>>>      **CONST_READ_MOSTLY**
>>>>        When a variable is tagged with the __read_mostly annotation, it is a
> 

